import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var showingImporter = false
    @State private var selectedFileName = "Ningún archivo seleccionado"
    @State private var status = "Listo para importar una IPA"

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.035, green: 0.045, blue: 0.075).ignoresSafeArea()
                VStack(spacing: 22) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 58)).foregroundStyle(.cyan)
                    Text("CERTIVA DIGITAL")
                        .font(.title2.bold()).foregroundStyle(.white)
                    Text("CERTIVA SIGNER")
                        .font(.largeTitle.bold()).foregroundStyle(.white)
                    Text("Importa y organiza tus archivos IPA y complementos.")
                        .multilineTextAlignment(.center).foregroundStyle(.white.opacity(0.75))
                    Button { showingImporter = true } label: {
                        Label("Seleccionar archivo IPA", systemImage: "doc.badge.plus")
                            .frame(maxWidth: .infinity).padding()
                    }
                    .buttonStyle(.borderedProminent).tint(.cyan)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Archivo").font(.headline).foregroundStyle(.white)
                        Text(selectedFileName).foregroundStyle(.white.opacity(0.7))
                        Text(status).font(.footnote).foregroundStyle(.cyan)
                    }.frame(maxWidth: .infinity, alignment: .leading)
                    Spacer()
                    Text("Prototipo: todavía no firma ni inyecta tweaks.")
                        .font(.caption).foregroundStyle(.white.opacity(0.55))
                }.padding(24)
            }
            .toolbar(.hidden, for: .navigationBar)
            .fileImporter(isPresented: $showingImporter, allowedContentTypes: [UTType(filenameExtension: "ipa") ?? .zip], allowsMultipleSelection: false) { result in
                switch result {
                case .success(let urls):
                    if let url = urls.first {
                        selectedFileName = url.lastPathComponent
                        status = "Archivo seleccionado; no se ha firmado."
                    }
                case .failure(let error): status = "Error: \(error.localizedDescription)"
                }
            }
        }
    }
}
