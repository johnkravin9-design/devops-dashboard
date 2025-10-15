async function loadData() {
    // Fetch repos
    const reposResp = await fetch('/repos');
    const repos = await reposResp.json();
    document.getElementById('repos').innerHTML = repos.repos.map(r => 
        `<div class="repo"><h3>${r.name}</h3><p>Stars: <span class="metric">${r.stars}</span> | Forks: ${r.forks} | Issues: ${r.issues}</p></div>`
    ).join('');

    // Fetch analytics
    const anaResp = await fetch('/analytics');
    const ana = await anaResp.json();
    document.getElementById('analytics').innerHTML = `<h3>Trends</h3><p>Avg Stars: ${ana.avg_stars} | Growth: ${ana.growth_rate}</p>`;
}

loadData();
setInterval(loadData, 30000);  // Refresh every 30s
