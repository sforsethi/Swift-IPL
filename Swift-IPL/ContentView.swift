//
//  ContentView.swift
//  Swift-IPL
//
//  Created by Raghav Sethi on 4/8/26.
//

import SwiftUI
import MapKit
import QuartzCore
import UIKit

struct ContentView: View {
    private enum ScreenState {
        case intro
        case letsGo
        case picker
    }

    private let cities: [CityMap] = [
        .init(
            name: "Delhi",
            spotlightTitle: "Swift Delhi",
            spotlightTagline: "City of chaos, chaat, and code-slinging champs.",
            overviewCenter: .init(latitude: 28.6139, longitude: 77.2090),
            overviewSpan: .init(latitudeDelta: 1.0, longitudeDelta: 1.0),
            focusCenter: .init(latitude: 28.6129, longitude: 77.2295),
            focusSpan: .init(latitudeDelta: 0.0006, longitudeDelta: 0.0006)
        ),
        .init(
            name: "Mumbai",
            spotlightTitle: "Swift Mumbai",
            spotlightTagline: "Maximum city energy with vada pav-fueled commits.",
            overviewCenter: .init(latitude: 19.0760, longitude: 72.8777),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 18.9220, longitude: 72.8347),
            focusSpan: .init(latitudeDelta: 0.0008, longitudeDelta: 0.0008)
        ),
        .init(
            name: "Ahmedabad",
            spotlightTitle: "Swift Ahmedabad",
            spotlightTagline: "Kites, khakras, and cricket chats between deploys.",
            overviewCenter: .init(latitude: 23.0225, longitude: 72.5714),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 23.0103, longitude: 72.5710),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Chennai",
            spotlightTitle: "Swift Chennai",
            spotlightTagline: "Filter coffee mornings, bug fixes before the sea breeze.",
            overviewCenter: .init(latitude: 13.0827, longitude: 80.2707),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 13.0820, longitude: 80.2757),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Bengaluru",
            spotlightTitle: "Swift Bengaluru",
            spotlightTagline: "Garden City hustle, startup muscle, zero chill.",
            overviewCenter: .init(latitude: 12.9716, longitude: 77.5946),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 12.9797, longitude: 77.5907),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Hyderabad",
            spotlightTitle: "Swift Hyderabad",
            spotlightTagline: "Biryani heat, Charminar beats, relentless commits.",
            overviewCenter: .init(latitude: 17.3850, longitude: 78.4867),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 17.3616, longitude: 78.4747),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Pune",
            spotlightTitle: "Swift Pune",
            spotlightTagline: "Student town vibes with sprints between monsoon showers.",
            overviewCenter: .init(latitude: 18.5204, longitude: 73.8567),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 18.5195, longitude: 73.8553),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Kozhikode",
            spotlightTitle: "Swift Kozhikode",
            spotlightTagline: "Malabar breezes mixing chai, code, and backwater lore.",
            overviewCenter: .init(latitude: 11.2588, longitude: 75.7804),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 11.2488, longitude: 75.7840),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        ),
        .init(
            name: "Surat",
            spotlightTitle: "Swift Surat",
            spotlightTagline: "Diamond cutters by day, pixel polishers by night.",
            overviewCenter: .init(latitude: 21.1702, longitude: 72.8311),
            overviewSpan: .init(latitudeDelta: 0.8, longitudeDelta: 0.8),
            focusCenter: .init(latitude: 21.1704, longitude: 72.8316),
            focusSpan: .init(latitudeDelta: 0.0005, longitudeDelta: 0.0005)
        )
    ]

    @State private var screenState: ScreenState = .intro
    @State private var boltPulse = false
    @State private var animationOpacity = 1.0
    @State private var selectedCityIndex = 0
    @State private var mapAnimationTrigger = 0
    @State private var didTriggerPickerAnimation = false
    @State private var boltCollapsed = true
    @State private var boltBounceAmount: CGFloat = 0
    @State private var textBounceAmount: CGFloat = 0

    var body: some View {
        ZStack {
            switch screenState {
            case .intro:
                introView
            case .letsGo:
                letsGoView
            case .picker:
                pickerView
            }
        }
        .animation(.easeInOut, value: screenState)
    }

    private var introView: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            Button(action: startLetsGoSequence) {
                Text("Quiz")
                    .font(.title3.bold())
                    .padding(.horizontal, 36)
                    .padding(.vertical, 16)
                    .foregroundColor(.white)
                    .background(
                        Capsule().fill(Color.accentColor)
                    )
                    .shadow(color: .accentColor.opacity(0.4), radius: 12, x: 0, y: 6)
            }
        }
    }

    private var letsGoView: some View {
        GeometryReader { proxy in
            ZStack {
                Color(.systemBackground)
                    .ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer(minLength: 0)

                    Image(systemName: "bolt.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: boltSize(for: proxy.size), height: boltSize(for: proxy.size))
                        .foregroundStyle(.yellow)
                        .scaleEffect(1 + boltBounceAmount)
                        .scaleEffect(boltPulse ? 1.08 : 1.0)
                        .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: boltPulse)

                    VStack(spacing: 12) {
                        Text("Let's Go!")
                            .font(.system(size: 42, weight: .heavy))
                            .foregroundStyle(.primary)

                        Text("Pick your city, Play the Quiz and Make your city win.")
                            .multilineTextAlignment(.center)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 24)
                    }
                    .scaleEffect(1 + textBounceAmount)
                    .offset(y: boltCollapsed ? 0 : proxy.size.height * 0.15)
                    .opacity(boltCollapsed ? 1 : 0)

                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .opacity(animationOpacity)
            }
        }
    }

    private var pickerView: some View {
        ZStack {
            TabView(selection: $selectedCityIndex) {
                ForEach(cities.indices, id: \.self) { index in
                    CityMapView(
                        city: cities[index],
                        isActive: index == selectedCityIndex,
                        animationTrigger: mapAnimationTrigger
                    )
                    .overlay(alignment: .bottom) {
                        SpotlightView(
                            title: cities[index].spotlightTitle,
                            tagline: cities[index].spotlightTagline
                        )
                        .padding(.bottom, 72)
                    }
                    .ignoresSafeArea()
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .ignoresSafeArea()

            VStack(spacing: 12) {
                Spacer()

                HStack(spacing: 8) {
                    ForEach(cities.indices, id: \.self) { index in
                        Circle()
                            .fill(index == selectedCityIndex ? Color.white : Color.white.opacity(0.3))
                            .frame(width: index == selectedCityIndex ? 12 : 8, height: index == selectedCityIndex ? 12 : 8)
                            .animation(.easeInOut(duration: 0.2), value: selectedCityIndex)
                    }
                }
                .padding(.bottom, 32)
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .allowsHitTesting(false)
        }
        .onAppear {
            guard !didTriggerPickerAnimation else { return }
            didTriggerPickerAnimation = true
            triggerMapAnimation()
        }
        .onChangeCompat(of: selectedCityIndex, perform: triggerMapAnimation)
    }

    private func startLetsGoSequence() {
        guard screenState == .intro else { return }

        let impactFeedback = UIImpactFeedbackGenerator(style: .heavy)
        impactFeedback.impactOccurred()

        boltPulse = false
        boltCollapsed = false
        boltBounceAmount = 0
        textBounceAmount = 0
        animationOpacity = 1
        screenState = .letsGo

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                boltCollapsed = true
            }
            triggerBounceReverb()
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.65) {
            boltPulse = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            withAnimation(.easeInOut(duration: 0.5)) {
                animationOpacity = 0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            withAnimation(.easeInOut(duration: 0.6)) {
                screenState = .picker
            }
            boltPulse = false
        }
    }

    private func triggerMapAnimation() {
        mapAnimationTrigger += 1
    }
}

extension ContentView {
    private func triggerBounceReverb() {
        let spring = Animation.interpolatingSpring(stiffness: 320, damping: 11)
        let settle = Animation.easeOut(duration: 0.35)

        withAnimation(spring) {
            boltBounceAmount = 0.14
            textBounceAmount = 0.08
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            withAnimation(settle) {
                boltBounceAmount = 0
                textBounceAmount = 0
            }
        }
    }

    private func boltSize(for size: CGSize) -> CGFloat {
        let maxDimension = min(size.width, size.height) * 0.9
        return boltCollapsed ? 100 : maxDimension
    }
}

private struct CityMap {
    let name: String
    let spotlightTitle: String
    let spotlightTagline: String
    let overviewRegion: MKCoordinateRegion
    let focusRegion: MKCoordinateRegion

    init(name: String,
         spotlightTitle: String,
         spotlightTagline: String,
         overviewCenter: CLLocationCoordinate2D,
         overviewSpan: MKCoordinateSpan,
         focusCenter: CLLocationCoordinate2D,
         focusSpan: MKCoordinateSpan) {
        self.name = name
        self.spotlightTitle = spotlightTitle
        self.spotlightTagline = spotlightTagline
        self.overviewRegion = .init(center: overviewCenter, span: overviewSpan)
        self.focusRegion = .init(center: focusCenter, span: focusSpan)
    }
}

private struct SpotlightView: View {
    let title: String
    let tagline: String
    let imageName: String

    init(title: String, tagline: String, imageName: String = "delhi-logo") {
        self.title = title
        self.tagline = tagline
        self.imageName = imageName
    }

    var body: some View {
        HStack(spacing: 16) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 72, height: 72)
                .clipShape(.circle)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.title3.bold())
                    .foregroundStyle(.black.opacity(0.85))

                Text(tagline)
                    .font(.callout.weight(.semibold))
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(.black.opacity(0.75))
            }
        }
        .padding(.vertical, 20)
        .padding(.horizontal, 28)
        .glassEffect(.regular, in: .rect(cornerRadius: 20))
    }
}

private struct CityMapView: UIViewRepresentable {
    let city: CityMap
    let isActive: Bool
    let animationTrigger: Int

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView(frame: .zero)
        configure(mapView)
        mapView.setCamera(camera(for: city.overviewRegion, pitch: 25), animated: false)
        context.coordinator.mapView = mapView
        return mapView
    }

    func updateUIView(_ mapView: MKMapView, context: Context) {
        configure(mapView)
        context.coordinator.mapView = mapView

        if isActive {
            startSequenceIfNeeded(on: mapView, coordinator: context.coordinator)
        } else {
            context.coordinator.lastAnimationTrigger = -1
            resetAnimation(on: mapView, coordinator: context.coordinator)
            mapView.setCamera(camera(for: city.overviewRegion, pitch: 25), animated: false)
        }
    }

    private func configure(_ mapView: MKMapView) {
        mapView.mapType = .mutedStandard
        mapView.pointOfInterestFilter = .excludingAll
        mapView.showsTraffic = false
        mapView.showsCompass = false
        mapView.showsScale = false
        mapView.isRotateEnabled = false
        mapView.isPitchEnabled = true
        mapView.isScrollEnabled = false
        mapView.isZoomEnabled = true
        mapView.isUserInteractionEnabled = true
    }

    private func startSequenceIfNeeded(on mapView: MKMapView, coordinator: Coordinator) {
        guard needsNewSequence(coordinator: coordinator) else { return }
        coordinator.lastAnimationTrigger = animationTrigger
        runSequence(on: mapView, coordinator: coordinator)
    }

    private func needsNewSequence(coordinator: Coordinator) -> Bool {
        coordinator.lastAnimationTrigger != animationTrigger
    }

    private func runSequence(on mapView: MKMapView, coordinator: Coordinator) {
        resetAnimation(on: mapView, coordinator: coordinator)
        mapView.setCamera(camera(for: city.overviewRegion, pitch: 25), animated: false)

        let triggerID = animationTrigger
        let preZoomDelay: TimeInterval = 0.35
        let zoomDuration: CFTimeInterval = 45

        DispatchQueue.main.async { [weak mapView] in
            guard let mapView else { return }
            guard coordinator.lastAnimationTrigger == triggerID else { return }

            DispatchQueue.main.asyncAfter(deadline: .now() + preZoomDelay) {
                guard coordinator.lastAnimationTrigger == triggerID else { return }
                coordinator.isShowingFocus = true

                CATransaction.begin()
                CATransaction.setAnimationDuration(zoomDuration)
                CATransaction.setCompletionBlock { [weak mapView] in
                    guard coordinator.lastAnimationTrigger == triggerID else { return }
                    guard let mapView else { return }
                    startRotationIfNeeded(on: mapView, coordinator: coordinator)
                }
                mapView.setCamera(camera(for: city.focusRegion, pitch: 60), animated: true)
                CATransaction.commit()
            }
        }
    }

    private func resetAnimation(on mapView: MKMapView, coordinator: Coordinator) {
        coordinator.isShowingFocus = false
        coordinator.isRotating = false
        coordinator.stopContinuousRotation()
        mapView.layer.removeAllAnimations()
    }

    private func camera(for region: MKCoordinateRegion, pitch: CGFloat) -> MKMapCamera {
        let metersPerDegreeLat = 111_000.0
        let metersPerDegreeLon = cos(region.center.latitude * .pi / 180) * 111_000.0
        let latMeters = region.span.latitudeDelta * metersPerDegreeLat
        let lonMeters = region.span.longitudeDelta * metersPerDegreeLon
        let maxMeters = max(latMeters, lonMeters)
        let distance = max(maxMeters * 0.7, 250)
        return MKMapCamera(lookingAtCenter: region.center, fromDistance: distance, pitch: pitch, heading: 0)
    }

    private func startRotationIfNeeded(on mapView: MKMapView, coordinator: Coordinator) {
        coordinator.startContinuousRotation(on: mapView, focusCenter: city.focusRegion.center)
    }

    final class Coordinator: NSObject {
        var isShowingFocus = false
        var isRotating = false
        var lastAnimationTrigger = -1
        weak var mapView: MKMapView?
        var displayLink: CADisplayLink?
        var lastRotationTimestamp: CFTimeInterval?
        var rotationCenter: CLLocationCoordinate2D?

        func startContinuousRotation(on mapView: MKMapView, focusCenter: CLLocationCoordinate2D) {
            guard !isRotating else { return }
            self.mapView = mapView
            rotationCenter = focusCenter
            lastRotationTimestamp = nil
            isRotating = true

            displayLink?.invalidate()
            let link = CADisplayLink(target: self, selector: #selector(updateRotation(_:)))
            link.add(to: .main, forMode: .common)
            displayLink = link
        }

        func stopContinuousRotation() {
            isRotating = false
            displayLink?.invalidate()
            displayLink = nil
            lastRotationTimestamp = nil
        }

        @objc private func updateRotation(_ link: CADisplayLink) {
            guard isRotating, let mapView = mapView else { return }
            let previous = lastRotationTimestamp ?? link.timestamp
            let deltaTime = link.timestamp - previous
            lastRotationTimestamp = link.timestamp
            guard deltaTime > 0 else { return }

            let degreesPerSecond: CLLocationDirection = 12
            let headingDelta = degreesPerSecond * deltaTime

            let currentCamera = mapView.camera
            let center = rotationCenter ?? currentCamera.centerCoordinate
            let newHeading = (currentCamera.heading + headingDelta).truncatingRemainder(dividingBy: 360)

            let updatedCamera = MKMapCamera(
                lookingAtCenter: center,
                fromDistance: currentCamera.centerCoordinateDistance,
                pitch: currentCamera.pitch,
                heading: newHeading
            )

            mapView.setCamera(updatedCamera, animated: false)
        }

    }
}

extension View {
    @ViewBuilder
    fileprivate func onChangeCompat<T: Equatable>(of value: T, perform action: @escaping () -> Void) -> some View {
        if #available(iOS 17, *) {
            onChange(of: value) { _, _ in action() }
        } else {
            onChange(of: value) { _ in action() }
        }
    }
}

#Preview {
    ContentView()
}
