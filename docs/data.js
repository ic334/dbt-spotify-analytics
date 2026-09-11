// PLACEHOLDER sample data so the dashboard renders before you build it.
// Regenerate with real numbers after `dbt run`:
//     python dashboard/build_dashboard_data.py
window.DASHBOARD_DATA = {
  "_sample": true,
  "genre_profile": [
    {"genre_label":"Latin","track_count":5155,"artist_count":900,"avg_popularity":47.0,"avg_danceability":0.71,"avg_energy":0.70,"avg_valence":0.61,"avg_acousticness":0.21,"avg_tempo":118.0},
    {"genre_label":"Pop","track_count":5507,"artist_count":1200,"avg_popularity":47.6,"avg_danceability":0.64,"avg_energy":0.70,"avg_valence":0.51,"avg_acousticness":0.12,"avg_tempo":120.0},
    {"genre_label":"Rap","track_count":5746,"artist_count":1100,"avg_popularity":43.2,"avg_danceability":0.72,"avg_energy":0.65,"avg_valence":0.50,"avg_acousticness":0.19,"avg_tempo":121.0},
    {"genre_label":"Rock","track_count":4951,"artist_count":950,"avg_popularity":42.1,"avg_danceability":0.52,"avg_energy":0.73,"avg_valence":0.54,"avg_acousticness":0.13,"avg_tempo":122.0},
    {"genre_label":"R&B","track_count":5431,"artist_count":1050,"avg_popularity":41.2,"avg_danceability":0.67,"avg_energy":0.59,"avg_valence":0.53,"avg_acousticness":0.24,"avg_tempo":116.0},
    {"genre_label":"EDM","track_count":6043,"artist_count":800,"avg_popularity":34.8,"avg_danceability":0.65,"avg_energy":0.80,"avg_valence":0.40,"avg_acousticness":0.08,"avg_tempo":127.0}
  ],
  "artist_leaderboard": [
    {"artist_name":"Sample Artist 1","track_count":12,"avg_popularity":78.0,"avg_energy":0.72,"avg_danceability":0.68,"avg_valence":0.55},
    {"artist_name":"Sample Artist 2","track_count":9,"avg_popularity":74.5,"avg_energy":0.66,"avg_danceability":0.71,"avg_valence":0.60},
    {"artist_name":"Sample Artist 3","track_count":8,"avg_popularity":72.0,"avg_energy":0.80,"avg_danceability":0.63,"avg_valence":0.48},
    {"artist_name":"Sample Artist 4","track_count":7,"avg_popularity":70.1,"avg_energy":0.58,"avg_danceability":0.74,"avg_valence":0.62},
    {"artist_name":"Sample Artist 5","track_count":6,"avg_popularity":68.4,"avg_energy":0.69,"avg_danceability":0.66,"avg_valence":0.51},
    {"artist_name":"Sample Artist 6","track_count":6,"avg_popularity":66.9,"avg_energy":0.63,"avg_danceability":0.70,"avg_valence":0.57},
    {"artist_name":"Sample Artist 7","track_count":5,"avg_popularity":65.2,"avg_energy":0.77,"avg_danceability":0.61,"avg_valence":0.45},
    {"artist_name":"Sample Artist 8","track_count":5,"avg_popularity":64.0,"avg_energy":0.60,"avg_danceability":0.72,"avg_valence":0.59}
  ],
  "popularity_by_year": [
    {"release_year":1970,"track_count":40,"avg_popularity":28.0,"avg_energy":0.55,"avg_valence":0.58},
    {"release_year":1980,"track_count":120,"avg_popularity":31.0,"avg_energy":0.60,"avg_valence":0.60},
    {"release_year":1990,"track_count":260,"avg_popularity":34.0,"avg_energy":0.62,"avg_valence":0.57},
    {"release_year":2000,"track_count":510,"avg_popularity":38.0,"avg_energy":0.66,"avg_valence":0.55},
    {"release_year":2010,"track_count":1400,"avg_popularity":42.0,"avg_energy":0.69,"avg_valence":0.52},
    {"release_year":2015,"track_count":2600,"avg_popularity":45.0,"avg_energy":0.70,"avg_valence":0.50},
    {"release_year":2018,"track_count":4200,"avg_popularity":48.0,"avg_energy":0.69,"avg_valence":0.49},
    {"release_year":2020,"track_count":3100,"avg_popularity":50.0,"avg_energy":0.68,"avg_valence":0.48}
  ],
  "energy_by_genre": [
    {"genre_label":"Latin","energy_tier":"High","track_count":3100},{"genre_label":"Latin","energy_tier":"Medium","track_count":1700},{"genre_label":"Latin","energy_tier":"Low","track_count":355},
    {"genre_label":"Pop","energy_tier":"High","track_count":3400},{"genre_label":"Pop","energy_tier":"Medium","track_count":1700},{"genre_label":"Pop","energy_tier":"Low","track_count":407},
    {"genre_label":"Rap","energy_tier":"High","track_count":3000},{"genre_label":"Rap","energy_tier":"Medium","track_count":2200},{"genre_label":"Rap","energy_tier":"Low","track_count":546},
    {"genre_label":"Rock","energy_tier":"High","track_count":3500},{"genre_label":"Rock","energy_tier":"Medium","track_count":1100},{"genre_label":"Rock","energy_tier":"Low","track_count":351},
    {"genre_label":"R&B","energy_tier":"High","track_count":2200},{"genre_label":"R&B","energy_tier":"Medium","track_count":2500},{"genre_label":"R&B","energy_tier":"Low","track_count":731},
    {"genre_label":"EDM","energy_tier":"High","track_count":5200},{"genre_label":"EDM","energy_tier":"Medium","track_count":700},{"genre_label":"EDM","energy_tier":"Low","track_count":143}
  ],
  "scatter": [
    {"genre_label":"Pop","danceability":0.64,"valence":0.52},{"genre_label":"EDM","danceability":0.65,"valence":0.40},
    {"genre_label":"Rap","danceability":0.72,"valence":0.50},{"genre_label":"Rock","danceability":0.52,"valence":0.55},
    {"genre_label":"Latin","danceability":0.71,"valence":0.61},{"genre_label":"R&B","danceability":0.67,"valence":0.53}
  ]
};
