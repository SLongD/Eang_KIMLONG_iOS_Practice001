import UIKit

class Car {
    var brand: String
    var model: String
    var yearCreate: Int
    var currentYear: Int
    var age: Int {
        return currentYear - yearCreate
    }
    
    init?(brand: String, model: String, yearCreate: Int, currentYear: Int) {
        guard yearCreate <= currentYear else { return nil }
        guard yearCreate != 0, currentYear != 0 else { return nil }
        guard !brand.isEmpty, !model.isEmpty else { return nil }
        self.brand = brand
        self.model = model
        self.yearCreate = yearCreate
        self.currentYear = currentYear
    }
}
let currentDate : Date = Date()
let currentYear : Int = Calendar.current.component(.year, from: currentDate)
let listOfCar: [Car] = [
    Car(brand: "Toyota", model: "Corolla", yearCreate: 2010, currentYear: currentYear),
    Car(brand: "Honda", model: "Civic", yearCreate: 2015, currentYear: currentYear),
    Car(brand: "Ford", model: "Focus", yearCreate: 2012, currentYear: currentYear)
].compactMap { $0 }
for car in listOfCar {
    print("Car info: \(car.brand)  \(car.model) \(car.yearCreate) was created \(car.age) years olds")
}


