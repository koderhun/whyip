export function fetchLocationData(root) {
  root.dataLoaded = false;
  root.countryName = "Loading...";
  root.cityName = "Loading...";
  root.ispName = "Loading...";

  const xhr = new XMLHttpRequest();
  const url =
    "http://ip-api.com/json/?fields=status,country,countryCode,city,isp";

  xhr.open("GET", url, true);
  xhr.timeout = 5000;

  xhr.onreadystatechange = () => {
    if (xhr.readyState === XMLHttpRequest.DONE) {
      if (xhr.status === 200) {
        try {
          const response = JSON.parse(xhr.responseText);
          if (response.status === "success") {
            root.countryName = response.country;
            root.countryCode = response.countryCode;
            root.cityName = response.city;
            root.ispName = response.isp;
            root.dataLoaded = true;
          } else {
            root.countryName = "Not detected";
            root.cityName = "Not detected";
            root.ispName = "API error";
            root.dataLoaded = true;
          }
        } catch (e) {
          root.countryName = "Parse error";
          root.cityName = "";
          root.ispName = "";
          root.dataLoaded = true;
        }
      } else {
        root.countryName = "Network error";
        root.cityName = "";
        root.ispName = "";
        root.dataLoaded = true;
      }
    }
  };

  xhr.onerror = () => {
    root.countryName = "No connection";
    root.cityName = "";
    root.ispName = "";
    root.dataLoaded = true;
  };

  xhr.send();
}

export function getFlag(countryCode) {
  if (countryCode.length !== 2) return "🌐";
  const offset = 127397;
  const chars = [...countryCode.toUpperCase()];
  if (chars.length !== 2) return "🌐";
  return (
    String.fromCodePoint(chars[0].charCodeAt(0) + offset) +
    String.fromCodePoint(chars[1].charCodeAt(0) + offset)
  );
}
