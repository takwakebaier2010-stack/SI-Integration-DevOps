// Exécuté par scripts/03-mongo-checks.ps1 (mongosh bisdb /tmp/checks.js)
print("Total restaurants :", db.restaurants.countDocuments());
printjson(db.restaurants.findOne({}, { name: 1, borough: 1, cuisine: 1, _id: 0 }));
printjson(db.restaurants.aggregate([
  { $group: { _id: "$borough", n: { $sum: 1 } } },
  { $sort: { n: -1 } }
]).toArray());
