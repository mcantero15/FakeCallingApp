import MapKit
import SwiftUI
import CoreLocationUI

struct MapView: View {
    
    @State private var position: MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var locationManager = LocationManager()
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Map(position: $position) {
                UserAnnotation()
            }
            .mapControls{
                MapUserLocationButton()
                MapPitchToggle()
            }
            Button {
                sendCurrentLocation()
            } label: {
                Text("Send Current Location")
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(.blue, in: RoundedRectangle(cornerRadius: 5))
                
            }
            .padding()
        }
    }
    
    //MARK: - Private
    
    private func sendCurrentLocation() {
        let number = ""
        let body = "\(locationManager.location?.coordinate.latitude ?? 0.0), \(locationManager.location?.coordinate.longitude ?? 0.0)"
        let sms = "sms:\(number)&body=\(body)"
        guard let encoded = sms.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: encoded) else { return }
        UIApplication.shared.open(url)
    }
}

#Preview {
    MapView()
}
