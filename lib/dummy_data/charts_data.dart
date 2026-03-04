class UsersAgeData {
  const UsersAgeData(this.age, this.percent);

  final String age;
  final double percent;
}

const List<UsersAgeData> femaleData = <UsersAgeData>[
  UsersAgeData('Apr/29', 8.0),
  UsersAgeData('Apr/19', 5),
  UsersAgeData('Apr/16', 0),
  UsersAgeData('Apr/02', 5),
  UsersAgeData('Mar/29', 2),
];

const List<UsersAgeData> maleData = <UsersAgeData>[
  UsersAgeData('Apr/29', 4.5),
  UsersAgeData('Apr/19', 20),
  UsersAgeData('Apr/16', 10),
  UsersAgeData('Apr/02', 15),
  UsersAgeData('Mar/29', 5),
];

const Map<int, List<double>> activeUsersData = <int, List<double>>{
  1: [200, 310],
  2: [305, 450],
  3: [270, 390],
  4: [210, 310],
  5: [100, 160],
  6: [300, 450],
  7: [210, 310],
  8: [150, 210],
  9: [210, 310],
  10: [210, 308],
};
