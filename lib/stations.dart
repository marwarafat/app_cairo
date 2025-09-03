class Station {
  final String name;
  final String line;
  final List<String> neighbors;

  Station({required this.name, required this.line, required this.neighbors});
}

final List<Station> allStations = [
  Station(name: 'Helwan', line: 'Line 1', neighbors: ['Helwan University']),
  Station(
    name: 'Helwan University',
    line: 'Line 1',
    neighbors: ['Helwan', 'Hadayek Helwan'],
  ),
  Station(
    name: 'Hadayek Helwan',
    line: 'Line 1',
    neighbors: ['Helwan University', 'El-Maasara'],
  ),
  Station(
    name: 'El-Maasara',
    line: 'Line 1',
    neighbors: ['Hadayek Helwan', 'Tora El-Asmant'],
  ),
  Station(
    name: 'Tora El-Asmant',
    line: 'Line 1',
    neighbors: ['El-Maasara', 'Kozzika'],
  ),
  Station(
    name: 'Kozzika',
    line: 'Line 1',
    neighbors: ['Tora El-Asmant', 'Tora El-Balad'],
  ),
  Station(
    name: 'Tora El-Balad',
    line: 'Line 1',
    neighbors: ['Kozzika', 'Sakanat El-Maadi'],
  ),
  Station(
    name: 'Sakanat El-Maadi',
    line: 'Line 1',
    neighbors: ['Tora El-Balad', 'Maadi'],
  ),
  Station(
    name: 'Maadi',
    line: 'Line 1',
    neighbors: ['Sakanat El-Maadi', 'Hadayek El-Maadi'],
  ),
  Station(
    name: 'Hadayek El-Maadi',
    line: 'Line 1',
    neighbors: ['Maadi', 'Dar El-Salam'],
  ),
  Station(
    name: 'Dar El-Salam',
    line: 'Line 1',
    neighbors: ['Hadayek El-Maadi', 'El-Zahraa'],
  ),
  Station(
    name: 'El-Zahraa',
    line: 'Line 1',
    neighbors: ['Dar El-Salam', 'Mar Girgis'],
  ),
  Station(
    name: 'Mar Girgis',
    line: 'Line 1',
    neighbors: ['El-Zahraa', 'El-Malek El-Saleh'],
  ),
  Station(
    name: 'El-Malek El-Saleh',
    line: 'Line 1',
    neighbors: ['Mar Girgis', 'Al-Sayeda Zeinab'],
  ),
  Station(
    name: 'Al-Sayeda Zeinab',
    line: 'Line 1',
    neighbors: ['El-Malek El-Saleh', 'Saad Zaghloul'],
  ),
  Station(
    name: 'Saad Zaghloul',
    line: 'Line 1',
    neighbors: ['Al-Sayeda Zeinab', 'Sadat'],
  ),
  Station(
    name: 'Sadat',
    line: 'Line 1',
    neighbors: ['Saad Zaghloul', 'Nasser'],
  ),
  Station(name: 'Nasser', line: 'Line 1', neighbors: ['Sadat', 'Orabi']),
  Station(name: 'Orabi', line: 'Line 1', neighbors: ['Nasser', 'Al-Shohadaa']),
  Station(name: 'Al-Shohadaa', line: 'Line 1', neighbors: ['Orabi', 'Ghamra']),
  Station(
    name: 'Ghamra',
    line: 'Line 1',
    neighbors: ['Al-Shohadaa', 'El-Demerdash'],
  ),
  Station(
    name: 'El-Demerdash',
    line: 'Line 1',
    neighbors: ['Ghamra', 'Manshiet El-Sadr'],
  ),
  Station(
    name: 'Manshiet El-Sadr',
    line: 'Line 1',
    neighbors: ['El-Demerdash', 'Saray El-Qobba'],
  ),
  Station(
    name: 'Saray El-Qobba',
    line: 'Line 1',
    neighbors: ['Manshiet El-Sadr', 'Hammamat El-Qobba'],
  ),
  Station(
    name: 'Hammamat El-Qobba',
    line: 'Line 1',
    neighbors: ['Saray El-Qobba', 'Kobri El-Qobba'],
  ),
  Station(
    name: 'Kobri El-Qobba',
    line: 'Line 1',
    neighbors: ['Hammamat El-Qobba', 'Hadayek El-Zaitoun'],
  ),
  Station(
    name: 'Hadayek El-Zaitoun',
    line: 'Line 1',
    neighbors: ['Kobri El-Qobba', 'Helmeyet El-Zaitoun'],
  ),
  Station(
    name: 'Helmeyet El-Zaitoun',
    line: 'Line 1',
    neighbors: ['Hadayek El-Zaitoun', 'New El-Marg'],
  ),
  Station(
    name: 'New El-Marg',
    line: 'Line 1',
    neighbors: ['Helmeyet El-Zaitoun'],
  ),

  Station(
    name: 'Shubra Al Khaimah',
    line: 'Line 2',
    neighbors: ['Koleyet El-Zeraa'],
  ),
  Station(
    name: 'Koleyet El-Zeraa',
    line: 'Line 2',
    neighbors: ['Shubra Al Khaimah', 'Mezallat'],
  ),
  Station(
    name: 'Mezallat',
    line: 'Line 2',
    neighbors: ['Koleyet El-Zeraa', 'Khalafawy'],
  ),
  Station(
    name: 'Khalafawy',
    line: 'Line 2',
    neighbors: ['Mezallat', 'St. Teresa'],
  ),
  Station(
    name: 'St. Teresa',
    line: 'Line 2',
    neighbors: ['Khalafawy', 'Rod El-Farag'],
  ),
  Station(
    name: 'Rod El-Farag',
    line: 'Line 2',
    neighbors: ['St. Teresa', 'Masarra'],
  ),
  Station(
    name: 'Masarra',
    line: 'Line 2',
    neighbors: ['Rod El-Farag', 'Al-Shohadaa'],
  ),
  Station(
    name: 'Al-Shohadaa',
    line: 'Line 2',
    neighbors: ['Masarra', 'Attaba', 'Orabi'],
  ),
  Station(
    name: 'Attaba',
    line: 'Line 2',
    neighbors: ['Al-Shohadaa', 'Mohamed Naguib', 'Nasser'],
  ),
  Station(
    name: 'Mohamed Naguib',
    line: 'Line 2',
    neighbors: ['Attaba', 'Sadat'],
  ),
  Station(
    name: 'Sadat',
    line: 'Line 2',
    neighbors: ['Mohamed Naguib', 'Opera'],
  ),
  Station(name: 'Opera', line: 'Line 2', neighbors: ['Sadat', 'Dokki']),
  Station(name: 'Dokki', line: 'Line 2', neighbors: ['Opera', 'El Bohoth']),
  Station(
    name: 'El Bohoth',
    line: 'Line 2',
    neighbors: ['Dokki', 'Cairo University'],
  ),
  Station(
    name: 'Cairo University',
    line: 'Line 2',
    neighbors: ['El Bohoth', 'Faisal', 'Kit-Kat'],
  ),
  Station(
    name: 'Faisal',
    line: 'Line 2',
    neighbors: ['Cairo University', 'Giza'],
  ),
  Station(
    name: 'Giza',
    line: 'Line 2',
    neighbors: ['Faisal', 'Omm El-Masryeen'],
  ),
  Station(
    name: 'Omm El-Masryeen',
    line: 'Line 2',
    neighbors: ['Giza', 'Sakiat Mekky'],
  ),
  Station(
    name: 'Sakiat Mekky',
    line: 'Line 2',
    neighbors: ['Omm El-Masryeen', 'El Monib'],
  ),
  Station(name: 'El Monib', line: 'Line 2', neighbors: ['Sakiat Mekky']),

  Station(name: 'Adly Mansour', line: 'Line 3', neighbors: ['El Haykestep']),
  Station(
    name: 'El Haykestep',
    line: 'Line 3',
    neighbors: ['Adly Mansour', 'Omar Ibn El Khattab'],
  ),
  Station(
    name: 'Omar Ibn El Khattab',
    line: 'Line 3',
    neighbors: ['El Haykestep', 'Qubaa'],
  ),
  Station(
    name: 'Qubaa',
    line: 'Line 3',
    neighbors: ['Omar Ibn El Khattab', 'Hesham Barakat'],
  ),
  Station(
    name: 'Hesham Barakat',
    line: 'Line 3',
    neighbors: ['Qubaa', 'El Nozha'],
  ),
  Station(
    name: 'El Nozha',
    line: 'Line 3',
    neighbors: ['Hesham Barakat', 'El Shams Club'],
  ),
  Station(
    name: 'El Shams Club',
    line: 'Line 3',
    neighbors: ['El Nozha', 'Alf Masken'],
  ),
  Station(
    name: 'Alf Masken',
    line: 'Line 3',
    neighbors: ['El Shams Club', 'Heliopolis'],
  ),
  Station(
    name: 'Heliopolis',
    line: 'Line 3',
    neighbors: ['Alf Masken', 'Haroun'],
  ),
  Station(
    name: 'Haroun',
    line: 'Line 3',
    neighbors: ['Heliopolis', 'Al-Ahram'],
  ),
  Station(
    name: 'Al-Ahram',
    line: 'Line 3',
    neighbors: ['Haroun', 'Koleyet El-Banat'],
  ),
  Station(
    name: 'Koleyet El-Banat',
    line: 'Line 3',
    neighbors: ['Al-Ahram', 'Stadium'],
  ),
  Station(
    name: 'Stadium',
    line: 'Line 3',
    neighbors: ['Koleyet El-Banat', 'Fair Zone'],
  ),
  Station(
    name: 'Fair Zone',
    line: 'Line 3',
    neighbors: ['Stadium', 'Abbassiya'],
  ),
  Station(
    name: 'Abbassiya',
    line: 'Line 3',
    neighbors: ['Fair Zone', 'Abdou Pasha'],
  ),
  Station(
    name: 'Abdou Pasha',
    line: 'Line 3',
    neighbors: ['Abbassiya', 'El Geish'],
  ),
  Station(
    name: 'El Geish',
    line: 'Line 3',
    neighbors: ['Abdou Pasha', 'Bab El Shaariya'],
  ),
  Station(
    name: 'Bab El Shaariya',
    line: 'Line 3',
    neighbors: ['El Geish', 'Attaba'],
  ),
  Station(
    name: 'Attaba',
    line: 'Line 3',
    neighbors: ['Bab El Shaariya', 'Nasser'],
  ),
  Station(name: 'Nasser', line: 'Line 3', neighbors: ['Attaba', 'Maspero']),
  Station(
    name: 'Maspero',
    line: 'Line 3',
    neighbors: ['Nasser', 'Safaa Hegazy'],
  ),
  Station(
    name: 'Safaa Hegazy',
    line: 'Line 3',
    neighbors: ['Maspero', 'Kit-Kat'],
  ),
  Station(
    name: 'Kit-Kat',
    line: 'Line 3',
    neighbors: ['Safaa Hegazy', 'Cairo University'],
  ),
  Station(
    name: 'Cairo University',
    line: 'Line 3',
    neighbors: ['Kit-Kat', 'Boulak El Dakrour'],
  ),
  Station(
    name: 'Boulak El Dakrour',
    line: 'Line 3',
    neighbors: ['Cairo University', 'Gamat El Dowal'],
  ),
  Station(
    name: 'Gamat El Dowal',
    line: 'Line 3',
    neighbors: ['Boulak El Dakrour', 'Wadi El Nile'],
  ),
  Station(
    name: 'Wadi El Nile',
    line: 'Line 3',
    neighbors: ['Gamat El Dowal', 'Tawfikia'],
  ),
  Station(name: 'Tawfikia', line: 'Line 3', neighbors: ['Wadi El Nile']),
  Station(name: 'Sudan', line: 'Line 3', neighbors: ['Imbaba']),
  Station(name: 'Imbaba', line: 'Line 3', neighbors: ['Sudan', 'El Bohy']),
  Station(name: 'El Bohy', line: 'Line 3', neighbors: ['Imbaba', 'El Qawmia']),
  Station(
    name: 'El Qawmia',
    line: 'Line 3',
    neighbors: ['El Bohy', 'Ring Road'],
  ),
  Station(
    name: 'Ring Road',
    line: 'Line 3',
    neighbors: ['El Qawmia', 'Rod El Farag Corridor'],
  ),
  Station(
    name: 'Rod El Farag Corridor',
    line: 'Line 3',
    neighbors: ['Ring Road'],
  ),
];
