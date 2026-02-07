//
//  ContentView.swift
//  gnix_notes Watch App
//
//  Created by Davi Gomes Florencio on 07/02/26.
//

import SwiftUI

struct ContentView: View {
  
  @AppStorage("lineCount") var lineCount :Int = 1
  
  @State private var notes: [Note] = [Note]()
  @State private var text: String = ""
  
  
  func getDocumentsDirectory() -> URL {
    let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
    return paths[0]
  }
  
  func load(){
    DispatchQueue.main.async {
      do{
        let url = getDocumentsDirectory().appendingPathComponent("notes")
        if FileManager.default.fileExists(atPath: url.path){
          let data = try Data(contentsOf: url)
          notes = try! JSONDecoder().decode([Note].self, from: data)
        }
      }catch {
        print("Load data is failed")
      }
    }
  }
  
  func save(){
    do{
      let data = try JSONEncoder().encode(notes)
      let url = getDocumentsDirectory().appendingPathComponent("notes")
      try data.write(to: url)
    }catch {
      print("Save data is failed")
    }
  }
  
  func delete(offsets: IndexSet) {
    withAnimation {
      notes.remove(atOffsets: offsets)
      save()
    }
  }
  
  var body: some View {
    NavigationStack {
      VStack {
        HStack(alignment: .center,spacing:6){
          TextField("Add New Note", text: $text)
          
          Button{
            guard text.isEmpty == false else { return }
            let note = Note(id: UUID(), text: text)
            notes.append(note)
            text = ""
            save()
          }label: {
            Image(systemName: "plus.circle")
          }
          .fixedSize()
          .buttonStyle(BorderedButtonStyle(tint: .accentColor))
          .foregroundColor(.accentColor)
        }
        
        Spacer()
        
        if notes.count >= 1 {
          List{
            ForEach(0..<notes.count,id: \.self){ index in
              NavigationLink(
                destination: DetailView(note: notes[index], count: notes.count, index: index),
              ){
                HStack(){
                  Capsule()
                    .frame(width: 4)
                    .foregroundColor(.accentColor)
                  Text(notes[index].text)
                    .lineLimit(lineCount)
                    .padding(.leading,5)
                }
              }
            }
            .onDelete(perform: delete)
          }
        }else{
          Spacer()
          Image(systemName: "note.text")
            .resizable()
            .scaledToFit()
            .foregroundColor(.gray)
            .opacity(0.25)
            .padding(25)
          Spacer()
        }
        
      }
      .navigationTitle("Notes")
      .onAppear(perform: {
        load()
      })
    }
  }
}

#Preview {
  ContentView()
}
