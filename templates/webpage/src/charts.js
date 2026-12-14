(() => {
  const container = document.getElementById("sample-chart");
  if (!container) return;
  if (!window.d3) {
    container.dataset.unavailable = "true";
    return; // Keep the text fallback when the CDN is unavailable.
  }

  const data = [
    { label: "A", value: 4 },
    { label: "B", value: 7 },
    { label: "C", value: 5 },
    { label: "D", value: 9 },
  ];
  const width = 640;
  const height = 300;
  const margin = { top: 24, right: 20, bottom: 40, left: 40 };
  const x = d3.scaleBand()
    .domain(data.map((item) => item.label))
    .range([margin.left, width - margin.right])
    .padding(0.25);
  const y = d3.scaleLinear()
    .domain([0, 10])
    .range([height - margin.bottom, margin.top]);

  const svg = d3.select(container).append("svg")
    .attr("viewBox", `0 0 ${width} ${height}`)
    .attr("role", "img")
    .attr("aria-labelledby", "sample-chart-title sample-chart-description");
  svg.append("title").attr("id", "sample-chart-title").text("Example values");
  svg.append("desc").attr("id", "sample-chart-description")
    .text("Bar chart: A is 4, B is 7, C is 5, and D is 9.");
  svg.append("g")
    .attr("transform", `translate(0,${height - margin.bottom})`)
    .call(d3.axisBottom(x));
  svg.append("g")
    .attr("transform", `translate(${margin.left},0)`)
    .call(d3.axisLeft(y).ticks(5));
  svg.append("g").selectAll("rect")
    .data(data).join("rect")
    .attr("class", "chart-bar")
    .attr("x", (item) => x(item.label))
    .attr("y", (item) => y(item.value))
    .attr("width", x.bandwidth())
    .attr("height", (item) => y(0) - y(item.value))
    .append("title")
    .text((item) => `${item.label}: ${item.value}`);
})();
