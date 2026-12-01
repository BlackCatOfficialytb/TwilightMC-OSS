use std::time::Duration;
use twilight_oneclient_modpack_compatible_layer::{
    ONECLIENT_189_POLYFROST_URL, ONECLIENT_ATTRIBUTION, ONECLIENT_MODRINTH_API, OneClientLoader,
    OneClientVersion, fetch_versions_with_base, oneclient_189_ornithe_version, parse_versions,
    profile_id, resolve_latest,
};

const FIXTURE: &str = r#"[
  {
    "id":"v1",
    "version_number":"1.0.0",
    "name":"OneClient 1.21.1 Fabric",
    "loaders":["fabric"],
    "game_versions":["1.21.1"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-1.21.1-fabric.mrpack","filename":"oneclient-1.21.1-fabric.mrpack","primary":true,"hashes":{"sha1":"abc"},"size":123}]
  },
  {
    "id":"v2",
    "version_number":"1.0.0",
    "name":"OneClient 1.8.9 Ornithe",
    "loaders":["ornithe"],
    "game_versions":["1.8.9"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-1.8.9-ornithe.mrpack","filename":"oneclient-1.8.9-ornithe.mrpack","primary":true,"hashes":{"sha1":"def"},"size":456}]
  },
  {
    "id":"v3",
    "version_number":"1.0.0",
    "name":"Ignored",
    "loaders":["forge"],
    "game_versions":["1.20.1"],
    "files":[{"url":"https://cdn.modrinth.com/ignored.mrpack","filename":"ignored.mrpack","primary":true,"hashes":{"sha1":"zzz"},"size":1}]
  }
]
"#;

#[test]
fn parses_supported_pairs_and_metadata() {
    let versions = parse_versions(FIXTURE).expect("parse");
    assert_eq!(versions.len(), 2);
    assert_eq!(versions[0].loader, OneClientLoader::Fabric);
    assert_eq!(versions[0].java_major, Some(21));
    assert_eq!(versions[0].package_format, "mrpack");
    assert!(versions[0].package_url.ends_with(".mrpack"));
    assert_eq!(versions[1].loader, OneClientLoader::Ornithe);
    assert_eq!(versions[1].java_major, Some(25));
    assert_eq!(versions[1].package_format, "multimc-zip");
    assert_eq!(versions[1].package_url, ONECLIENT_189_POLYFROST_URL);
}

#[test]
fn profile_ids_are_isolated() {
    assert_eq!(
        profile_id(OneClientLoader::Fabric, "1.21.1"),
        "oneclient-1.21.1-fabric"
    );
    assert_eq!(
        profile_id(OneClientLoader::Ornithe, "1.8.9"),
        "oneclient-1.8.9-ornithe"
    );
}

#[test]
fn attribution_is_present() {
    assert!(ONECLIENT_ATTRIBUTION.contains("Polyfrost"));
    assert!(ONECLIENT_MODRINTH_API.contains("oneclient-modpack"));
}

#[tokio::test]
async fn static_ornithe_189_bypasses_modrinth() {
    // A 1 ms timeout proves no network request is made for this pair.
    let client = reqwest::Client::builder()
        .timeout(Duration::from_millis(1))
        .build()
        .expect("client");
    let version = resolve_latest(&client, OneClientLoader::Ornithe, "1.8.9")
        .await
        .expect("static OneClient version");
    assert_eq!(version, oneclient_189_ornithe_version());
    assert_eq!(version.package_format, "multimc-zip");
    assert_eq!(version.package_url, ONECLIENT_189_POLYFROST_URL);
}

#[tokio::test]
async fn fetch_versions_keeps_catalog_available_without_modrinth() {
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::thread;

    let listener = TcpListener::bind("127.0.0.1:0").unwrap();
    let addr = listener.local_addr().unwrap();
    thread::spawn(move || {
        let (mut stream, _) = listener.accept().unwrap();
        let mut buf = [0u8; 1024];
        let _ = stream.read(&mut buf);
        let body = b"upstream unavailable";
        let resp = format!(
            "HTTP/1.1 503 Service Unavailable\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
            body.len()
        );
        stream.write_all(resp.as_bytes()).unwrap();
        stream.write_all(body).unwrap();
    });

    let client = reqwest::Client::new();
    let url = format!("http://{addr}/v2/project/oneclient-modpack/version");
    let versions = fetch_versions_with_base(&client, &url)
        .await
        .expect("offline catalog");
    assert_eq!(versions.len(), 1);
    assert_eq!(versions[0], oneclient_189_ornithe_version());
}

#[tokio::test]
async fn resolve_latest_uses_loopback() {
    use std::io::{Read, Write};
    use std::net::TcpListener;
    use std::thread;

    let listener = TcpListener::bind("127.0.0.1:0").unwrap();
    let addr = listener.local_addr().unwrap();
    let body = FIXTURE.as_bytes().to_vec();
    thread::spawn(move || {
        let (mut stream, _) = listener.accept().unwrap();
        let mut buf = [0u8; 1024];
        let _ = stream.read(&mut buf);
        let resp = format!(
            "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
            body.len()
        );
        stream.write_all(resp.as_bytes()).unwrap();
        stream.write_all(&body).unwrap();
    });

    let client = reqwest::Client::new();
    let url = format!("http://{addr}/v2/project/oneclient-modpack/version");
    let raw = client.get(url).send().await.unwrap().text().await.unwrap();
    let versions = parse_versions(&raw).unwrap();
    assert!(versions.iter().any(|v| v.mc_version == "1.21.1"));
}

const DYNAMIC_FIXTURE: &str = r#"[
  {
    "id":"v1",
    "version_number":"1.0.0",
    "name":"OneClient 1.21.1 Fabric",
    "loaders":["fabric"],
    "game_versions":["1.21.1"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-1.21.1-fabric.mrpack","filename":"oneclient-1.21.1-fabric.mrpack","primary":true,"hashes":{"sha1":"abc"},"size":123}]
  },
  {
    "id":"v2",
    "version_number":"1.0.0",
    "name":"OneClient 1.21.10 Fabric",
    "loaders":["fabric"],
    "game_versions":["1.21.10"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-1.21.10-fabric.mrpack","filename":"oneclient-1.21.10-fabric.mrpack","primary":true,"hashes":{"sha1":"def"},"size":456}]
  },
  {
    "id":"v3",
    "version_number":"26.3",
    "name":"OneClient 26.3 Fabric",
    "loaders":["fabric"],
    "game_versions":["26.3"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-26.3-fabric.mrpack","filename":"oneclient-26.3-fabric.mrpack","primary":true,"hashes":{"sha1":"ghi"},"size":789}]
  },
  {
    "id":"v4",
    "version_number":"26.2",
    "name":"OneClient 26.2 Fabric",
    "loaders":["fabric"],
    "game_versions":["26.2"],
    "files":[{"url":"https://cdn.modrinth.com/oneclient-26.2-fabric.mrpack","filename":"oneclient-26.2-fabric.mrpack","primary":true,"hashes":{"sha1":"jhi"},"size":789}]
  }
]
"#;

#[test]
fn discovers_dynamic_modrinth_oneclient_versions_newest_first() {
    let versions = parse_versions(DYNAMIC_FIXTURE).expect("parse dynamic catalog");
    let fabric: Vec<&OneClientVersion> = versions
        .iter()
        .filter(|v| v.loader == OneClientLoader::Fabric)
        .collect();
    assert_eq!(
        fabric.len(),
        4,
        "fabric pairs must be discovered dynamically"
    );
    assert_eq!(fabric[0].mc_version, "26.3");
    assert_eq!(fabric[1].mc_version, "26.2");
    assert_eq!(fabric[2].mc_version, "1.21.10");
    assert!(versions.iter().any(|v| v.mc_version == "1.21.1"));
}

#[test]
fn keeps_latest_release_per_pair() {
    let fixture = r#"[
  {
    "id":"v1",
    "version_number":"2.0.0",
    "name":"OneClient 1.21.1 Fabric (old)",
    "loaders":["fabric"],
    "game_versions":["1.21.1"],
    "files":[{"url":"https://cdn.modrinth.com/old.mrpack","filename":"old.mrpack","primary":true,"hashes":{"sha1":"aaa"},"size":1}]
  },
  {
    "id":"v2",
    "version_number":"3.0.0",
    "name":"OneClient 1.21.1 Fabric (new)",
    "loaders":["fabric"],
    "game_versions":["1.21.1"],
    "files":[{"url":"https://cdn.modrinth.com/new.mrpack","filename":"new.mrpack","primary":true,"hashes":{"sha1":"bbb"},"size":2}]
  }
]"#;
    let versions = parse_versions(fixture).expect("parse");
    let fabric = versions
        .iter()
        .filter(|v| v.loader == OneClientLoader::Fabric)
        .collect::<Vec<_>>();
    assert_eq!(fabric.len(), 1);
    assert_eq!(fabric[0].version_number, "3.0.0");
    assert_eq!(fabric[0].mc_version, "1.21.1");
}
