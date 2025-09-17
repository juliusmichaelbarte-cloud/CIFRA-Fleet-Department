import React, { useState, useEffect } from "react";

export default function App() {
  const initialVehicles = [
    { plate: "NGX 4853", whereabouts: "Batangas City", history: [] },
    { plate: "NGX 4856", whereabouts: "Batangas City", history: [] },
    { plate: "NFZ 2848", whereabouts: "Batangas City", history: [] },
    { plate: "CBP 5511", whereabouts: "Batangas City", history: [] },
    { plate: "CBP 1336", whereabouts: "Batangas City", history: [] },
    { plate: "ZSG 105", whereabouts: "Batangas City", history: [] },
    { plate: "UOF 225", whereabouts: "Batangas City", history: [] },
    { plate: "NQX 657", whereabouts: "Batangas City", history: [] },
    { plate: "WQT 225", whereabouts: "Batangas City", history: [] },
    { plate: "MAM 7806", whereabouts: "Batangas City", history: [] },
    { plate: "NBO 6586", whereabouts: "Batangas City", history: [] },
    { plate: "EMPTY", whereabouts: "Batangas City", history: [] },
  ];

  function safeLoadVehicles() {
    try {
      const raw = localStorage.getItem("vehicles");
      return raw ? JSON.parse(raw) : initialVehicles;
    } catch (e) {
      return initialVehicles;
    }
  }

  const [vehicles, setVehicles] = useState(() => safeLoadVehicles());
  const [selectedVehicle, setSelectedVehicle] = useState(null);
  const [activeTab, setActiveTab] = useState("Whereabouts");
  const [clock, setClock] = useState(new Date().toLocaleTimeString());
  const [selectedPlace, setSelectedPlace] = useState("");
  const [companyDestination, setCompanyDestination] = useState("");
  const [showCompanyInput, setShowCompanyInput] = useState(false);
  const [expanded, setExpanded] = useState({ Maintenance: true, Trip: true });
  const [formattedDate, setFormattedDate] = useState("");

  useEffect(() => {
    try {
      localStorage.setItem("vehicles", JSON.stringify(vehicles));
    } catch (e) {}
  }, [vehicles]);

  useEffect(() => {
    const timer = setInterval(
      () => setClock(new Date().toLocaleTimeString()),
      1000
    );
    return () => clearInterval(timer);
  }, []);

  const toggleExpand = (section) => {
    setExpanded((prev) => ({ ...prev, [section]: !prev[section] }));
  };

  const updateVehicle = (plate, updates) => {
    setVehicles((prev) =>
      prev.map((v) => {
        if (v.plate !== plate) return v;
        const { historyEntry, ...rest } = updates || {};
        const newV = { ...v, ...rest };
        if (historyEntry) {
          newV.history = [...(v.history || []), historyEntry];
        }
        return newV;
      })
    );
  };

  const handleMaintenanceSubmit = (e) => {
    e.preventDefault();
    const data = new FormData(e.target);
    updateVehicle(selectedVehicle, {
      historyEntry: {
        type: "Maintenance",
        date: data.get("date"),
        cv: data.get("cv"),
        reason: data.get("reason"),
        cost: data.get("cost"),
      },
    });
    e.target.reset();
    setActiveTab("History");
  };

  const handleTripsSubmit = (e) => {
    e.preventDefault();
    const data = new FormData(e.target);
    updateVehicle(selectedVehicle, {
      historyEntry: {
        type: "Trip",
        date: data.get("date"),
        purpose: data.get("purpose"),
        from: data.get("from"),
        to: data.get("to"),
        driver: data.get("driver"),
        request: data.get("request"),
      },
    });
    e.target.reset();
    setActiveTab("History");
  };

const handleFuelSubmit = (e) => {
    **e.preventDefault();

    const data = new FormData(e.target);

    updateVehicle(selectedVehicle, {

      historyEntry: {

        type: "Fuel",

        date: data.get("date"),

        bearer: data.get("bearer"),

        order: data.get("order"),

        gas: data.get("gas"),

        amount: data.get("amount"),

        request: data.get("request"),
      },
    });

    e.target.reset();

    setActiveTab("History");**



};


  const handleWhereaboutsSubmit = (e) => {
    e.preventDefault();
    updateVehicle(selectedVehicle, {
      whereabouts:
        selectedPlace === "Company Use"
          ? `Company Use - ${companyDestination}`
          : selectedPlace,
      historyEntry: {
        type: "Whereabouts",
        date: new Date().toLocaleString(),
        place:
          selectedPlace === "Company Use"
            ? `Company Use - ${companyDestination}`
            : selectedPlace,
      },
    });
    setActiveTab("History");
  };

  const handleReportsSubmit = (e) => {
    e.preventDefault();
    const file = e.target.report?.files?.[0];
    if (!file) return;
    updateVehicle(selectedVehicle, {
      historyEntry: {
        type: "Report",
        file: file.name,
        date: new Date().toLocaleString(),
      },
    });
    e.target.reset();
    setActiveTab("History");
  };

  const handleDateChange = (e) => {
    const dateValue = e.target.value; //yyyy-mm-dd
    if (dateValue) {
      const date = new Date(dateValue);
      const formatted = date.toLocaleDateString("en-US", {
        month: "long",
        day: "numeric",
        year: "numeric",
      });
      setFormattedDate(formatted);
    } else {
      setFormattedDate("");
    }
  };

  const selectedObj = selectedVehicle
    ? vehicles.find((v) => v.plate === selectedVehicle)
    : null;

  const getVehicleImage = (plate) => {
    switch (plate) {
      case "WQT 225":
        return {
          src: "https://www.mitsubishi-motors.com.ph/content/dam/mitsubishi-motors-ph/images/site-images/cars/l300/2020/L300-FB_1080_FL.png",
          alt: "an L300",
        };
      case "NGX 4856":
      case "NGX 4853":
      case "ZSG 105":
        return {
          src: "https://www.mitsubishi-motors.com.ph/content/dam/mitsubishi-motors-ph/images/site-images/cars/l300/2020/L300-FB_1080_FL.png",
          alt: "an L300",
        };
      case "NFZ 2848":
        return {
          src: "https://ygccars.com/wp-content/uploads/2020/09/Isuzu-TRAVIZ-Utility-Van-222.png",
          alt: "ISUZU TRAVIS",
        };
      case "CBP 5511":
      case "CBP 1336":
      case "MAM 7806":
        return {
          src: "https://carused.jp/images/elf/flatbody.jpg",
          alt: "ElfTruck",
        };
      case "NQX 657":
        return {
          src: "https://ygccars.com/wp-content/uploads/2020/09/Isuzu-d-max-white-2024.png",
          alt: "Pickup",
        };
      case "UOF 225":
      case "NBO 6586":
        return {
          src: "https://i0.wp.com/www.centromanufacturing.com/wp-content/uploads/2015/12/flexitruck-fr.jpg?fit=1080%2C1080&ssl=1",
          alt: "ISUZU",
        };
      default:
        return {
          src: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTA6PiGV-cOp_lk9OC-MHm2Vvap0ArztpRNlQ&s",
          alt: "No image",
        };
    }
  };

  const statusColor =
    selectedObj &&
    {
      "Batangas City": "bg-green-200 border-green-500",
      Makati: "bg-blue-200 border-blue-500",
      "Company Use": "bg-orange-200 border-orange-500",
      "Repair Shop": "bg-red-200 border-red-500",
    }[selectedObj.whereabouts]
      ? {
          "Batangas City": "bg-green-200 border-green-500",
          Makati: "bg-blue-200 border-blue-500",
          "Company Use": "bg-orange-200 border-orange-500",
          "Repair Shop": "bg-red-200 border-red-500",
        }[selectedObj.whereabouts]
      : "bg-green-200 border-green-400";

  return (
    <div className="min-h-screen bg-green-700">
      <header className="fixed top-0 left-0 right-0 bg-green-800 shadow-md flex items-center justify-between px-6 py-3 z-50">
        <div className="flex items-center gap-3">
          <img
            src="https://media.licdn.com/dms/image/v2/D560BAQGwtTvFVA5e_Q/company-logo_200_200/company-logo_200_200/0/1697595933193?e=2147483647&v=beta&t=W1ns6ZfPGwe6RzATto9wQZQs9cTA_F3J9Ddi5NUPNak"
            alt="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTA6PiGV-cOp_lk9OC-MHm2Vvap0ArztpRNlQ&s"
            className="h-12 w-12 rounded"
          />
          <h1 className="text-2xl font-bold text-white">
            CISC Fleet Department
          </h1>
        </div>
        <div className="text-xl font-mono text-white">{clock}</div>
      </header>

      <div className="pt-24 px-4">
        {!selectedObj && (
          <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-6">
            {vehicles.map((v) => {
              const { src, alt } = getVehicleImage(v.plate);
              return (
                <div
                  key={v.plate}
                  className="bg-white rounded-xl shadow-lg p-4 cursor-pointer"
                  onClick={() => {
                    setSelectedVehicle(v.plate);
                    setActiveTab("Maintenance");
                  }}
                >
                  <div className="flex flex-col items-center">
                    <img
                      src={src}
                      alt={alt}
                      className="w-32 h-32 object-contain rounded-lg mb-2"
                    />
                    <h2 className="text-lg font-bold">{v.plate}</h2>
                    <p className="text-sm text-black">
                      Whereabouts: {v.whereabouts}
                    </p>
                  </div>
                </div>
              );
            })}
          </div>
        )}

        {selectedObj && (
          <div className="bg-white shadow-lg rounded-xl p-6">
            <button
              className="mb-4 px-4 py-2 bg-gray-200 rounded-lg"
              onClick={() => setSelectedVehicle(null)}
            >
              Back
            </button>

            <div className={`p-4 border-2 rounded-lg mb-4 ${statusColor}`}>
              <h1 className="text-xl font-bold">
                {selectedObj.plate} – {selectedObj.whereabouts}
              </h1>
              <img
                src={getVehicleImage(selectedObj.plate).src}
                alt={getVehicleImage(selectedObj.plate).alt}
                className="w-full h-64 object-contain rounded mt-2"
              />
            </div>

            <div className="flex gap-2 mb-4">
              {[
                "Maintenance",
                "Trips",
                "Whereabouts",
                "Fuel",
                "Reports",
                "History",
              ].map((tab) => (
                <button
                  key={tab}
                  onClick={() => setActiveTab(tab)}
                  className={`px-4 py-2 rounded ${
                    activeTab === tab
                      ? "bg-green-800 text-white"
                      : "bg-gray-200"
                  }`}
                >
                  {tab}
                </button>
              ))}
            </div>

            {activeTab === "Maintenance" && (
              <form onSubmit={handleMaintenanceSubmit} className="space-y-2">
                <input
                  name="date"
                  type="date"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="cv"
                  placeholder="Job Order Number"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="reason"
                  placeholder="Reason / Description"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="cost"
                  type="number"
                  placeholder="Cost / Amount"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <div className="flex justify-center mt-4">
                  <button
                    type="submit"
                    className="px-4 py-2 bg-green-800 text-white rounded hover:bg-green-900"
                  >
                    Submit
                  </button>
                </div>
              </form>
            )}

            {activeTab === "Trips" && (
              <form onSubmit={handleTripsSubmit} className="space-y-2">
                <input
                  name="date"
                  type="date"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="purpose"
                  placeholder="Project / Client"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="from"
                  placeholder="Job Order Number"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="to"
                  placeholder="Location / Address"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring  focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="driver"
                  placeholder="Driver"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring  focus:ring-green-300 p-2 w-full rounded outline-none"
                />

                <input
                  name="request"
                  placeholder="Requested By"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring  focus:ring-green-300 p-2 w-full rounded outline-none"
                />

                <div className="flex justify-center mt-4">
                  <button
                    type="submit"
                    className="px-4 py-2 bg-green-800 text-white rounded hover:bg-green-900"
                  >
                    Submit
                  </button>
                </div>
              </form>
            )}

             {activeTab === "Fuel" \&\& (
              <form onSubmit={handleFuelSubmit} className="space-y-2">
                <input
                  name="date"
                  type="date"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="bearer"
                  placeholder="Bearer"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="order"
                  placeholder="Purchas Order Number"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="gas"
                  placeholder="Diesel / Gasoline"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />
                <input
                  name="amount"
                  type="number"
                  placeholder="Cost / Amount"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                />

                <div className="flex justify-center mt-4">
                  <button
                    type="submit"
                    className="px-4 py-2 bg-green-800 text-white rounded hover:bg-green-900"
                  >
                    Submit
                 </button>

                </div>
              </form>
         )}







            {activeTab === "Whereabouts" && (
              <form onSubmit={handleWhereaboutsSubmit} className="space-y-2">
                <select
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                  onChange={(e) => {
                    setSelectedPlace(e.target.value);
                    setShowCompanyInput(e.target.value === "Company Use");
                  }}
                  value={selectedPlace}
                >
                  <option value="">Select Location</option>
                  <option value="Batangas City">Batangas City</option>
                  <option value="Makati">Makati</option>
                  <option value="Company Use">Company Use</option>
                  <option value="Repair Shop">Repair Shop</option>
                </select>
                {showCompanyInput && (
                  <input
                    type="text"
                    placeholder="Enter Destination"
                    className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded outline-none"
                    onChange={(e) => setCompanyDestination(e.target.value)}
                    value={companyDestination}
                    required
                  />
                )}
                <button
                  type="submit"
                  className="px-4 py-2 bg-green-800 text-white rounded"
                >
                  Update
                </button>
              </form>
            )}

            {activeTab === "Reports" && (
              <form onSubmit={handleReportsSubmit} className="space-y-2">
                <input
                  name="report"
                  type="file"
                  accept=".pdf,.docx"
                  required
                  className="border border-green-500 focus:border-green-700 focus:ring focus:ring-green-300 p-2 w-full rounded"
                />
                <button
                  type="submit"
                  className="px-4 py-2 bg-green-800 text-white rounded"
                >
                  Upload Report
                </button>
              </form>
            )}

            {activeTab === "History" && (
              <div>
                <h2 className="text-lg font-bold mb-4">History</h2>
                {!selectedObj.history || selectedObj.history.length === 0 ? (
                  <p className="text-red-500">No history yet.</p>
                ) : (
                  (() => {
                    const grouped = selectedObj.history.reduce((acc, entry) => {
                      acc[entry.type] = acc[entry.type] || [];
                      acc[entry.type].push(entry);
                      return acc;
                    }, {});
                    return (
                      <div className="space-y-4">
                        {grouped["Maintenance"] && (
                          <div>
                            <button
                              className="w-full text-left font-bold bg-green-700 p-2 rounded"
                              onClick={() => toggleExpand("Maintenance")}
                            >
                              {expanded.Maintenance ? "▼" : "▶"} Maintenance
                            </button>
                            {expanded.Maintenance && (
                              <table className="table-auto border-collapse border border-gray-300 w-full mt-2">
                                <thead className="bg-green-100">
                                  <tr>
                                    <th className="border border-green-800 px-2 py-1">
                                      Date
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Job Order Number
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Reason / Description
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Cost / Amount
                                    </th>
                                  </tr>
                                </thead>
                                <tbody>
                                  {grouped["Maintenance"].map((entry, i) => (
                                    <tr key={`maintenance-${i}`}>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.date}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.cv}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.reason}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        ₱{entry.cost}
                                      </td>
                                    </tr>
                                  ))}
                                </tbody>
                              </table>
                            )}
                          </div>
                        )}

                        {grouped\["Fuel"] \&\& (

                          <div>
                            <button
                              className="w-full text-left font-bold bg-green-700 p-2 rounded"
                              onClick={() => toggleExpand("Fuel")}
                            >
                              {expanded.Fuel ? "▼" : "▶"} Fuel
                            </button>
                            {expanded.Fuel && (
                              <table className="table-auto border-collapse border border-gray-300 w-full mt-2">
                                <thead className="bg-green-100">
                                 <tr>

                                    <th className="border border-green-800 px-2 py-1">
                                      Date
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Bearer
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Purchase Order Number
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">



                                      Particular
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Amount
                                    </th>
                                  </tr>
                                </thead>
                                <tbody>
                                  {grouped["Fuel"].map((entry, i) => (
                                    <tr key={`fuel-${i}`}>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.date}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.bearer}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.order}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">



                                        {entry.gas}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        ₱{entry.amount}
                                      </td>
                                    </tr>
                                  ))}
                                </tbody>
                              </table>
                            )}
                          </div>
                       )}

                        {grouped["Whereabouts"] && (
                          <div>
                            <button
                              className="w-full text-left font-bold bg-green-700 p-2 rounded"
                              onClick={() => toggleExpand("Whereabouts")}
                            >
                              {expanded.Whereabouts ? "▼" : "▶"} Whereabouts
                            </button>
                            {expanded.Whereabouts && (
                              <table className="table-auto border-collapse border border-gray-300 w-full mt-2">
                                <thead className="bg-green-100">
                                  <tr>
                                    <th className="border border-green-800 px-2 py-1">
                                      Date
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Location
                                    </th>
                                  </tr>
                                </thead>
                                <tbody>
                                  {grouped["Whereabouts"].map((entry, i) => (
                                    <tr key={`whereabouts-${i}`}>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.date}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.place}
                                      </td>
                                    </tr>
                                  ))}
                                </tbody>
                              </table>
                            )}
                          </div>
                        )}

                        {grouped["Trip"] && (
                          <div>
                            <button
                              className="w-full text-left font-bold bg-green-700 p-2 rounded"
                              onClick={() => toggleExpand("Trip")}
                            >
                              {expanded.Trip ? "▼" : "▶"} Trips
                            </button>
                            {expanded.Trip && (
                              <table className="table-auto border-collapse border border-gray-300 w-full mt-2">
                                <thead className="bg-green-100">
                                  <tr>
                                    <th className="border border-green-800 px-2 py-1">
                                      Date
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Project / Client
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Job Order Number
                                    </th>
                                    <th className="border border-green-800 px-2 py-1">
                                      Location / Address
                                    </th>
                                  </tr>
                                </thead>
                                <tbody>
                                  {grouped["Trip"].map((entry, i) => (
                                    <tr key={`trip-${i}`}>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.date}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.purpose}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.from}
                                      </td>
                                      <td className="border border-green-800 px-2 py-1 text-center">
                                        {entry.to}
                                      </td>
                                    </tr>
                                  ))}
                                </tbody>
                              </table>
                            )}
                          </div>
                        )}
                      </div>
                    );
                  })()
                )}
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
}
