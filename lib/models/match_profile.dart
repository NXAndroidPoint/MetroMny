class MatchProfile {
  final String id, name, city, profession, height, maritalStatus, about, image;
  const MatchProfile({
    required this.id, required this.name, required this.city,
    required this.profession, required this.height, required this.maritalStatus,
    required this.about, required this.image,
  });
}

const demoProfiles = [
  MatchProfile(
    id: 'DM1024', name: 'Aarohi, 29', city: 'Delhi, India',
    profession: 'Marketing Professional', height: '5 ft 4 in',
    maritalStatus: 'Divorced',
    about: 'Warm, positive and family-oriented. I enjoy travelling, reading and meaningful conversations.',
    image: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=900',
  ),
  MatchProfile(
    id: 'DM1088', name: 'Nisha, 31', city: 'Gurugram, India',
    profession: 'Architect', height: '5 ft 5 in',
    maritalStatus: 'Divorced',
    about: 'Creative at heart and grounded in values. Looking forward to a genuine connection.',
    image: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=900',
  ),
  MatchProfile(
    id: 'DM1132', name: 'Priya, 28', city: 'Noida, India',
    profession: 'Software Engineer', height: '5 ft 3 in',
    maritalStatus: 'Widowed',
    about: 'Independent, caring and optimistic. I believe in building a relationship with trust.',
    image: 'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?w=900',
  ),
];
