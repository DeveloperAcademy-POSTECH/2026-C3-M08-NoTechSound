import Observation

@Observable
class ResultsViewModel {
    var currentPage: Int = 0
    var totalPages: Int = 2
    
    var artists: [Artist] = [
        Artist(name: "ZICO", attribute1: "POWERFUL", attribute2: "ROUGH", attribute3: "MID-LOW RANGE"),
        Artist(name: "Young Ji", attribute1: "BRIGHT", attribute2: "ENERGETIC", attribute3: "MID-HIGH RANGE"),
        Artist(name: "WOODZ", attribute1: "BREATHY", attribute2: "EMOTIONAL", attribute3: "MID-HIGH RANGE"),
        Artist(name: "V", attribute1: "DEEP", attribute2: "WARM TONE", attribute3: "LOW-MID RANGE"),
        Artist(name: "XIA", attribute1: "POWERFUL", attribute2: "DYNAMIC", attribute3: "WIDE RANGE"),
        Artist(name: "ROSÉ", attribute1: "WARM TONE", attribute2: "BREATHY", attribute3: "MID-HIGH RANGE"),
        Artist(name: "Jay Park", attribute1: "HUSKY", attribute2: "SMOOTH", attribute3: "MID RANGE"),
        Artist(name: "Lee MuJin", attribute1: "CLEAR", attribute2: "POWERFUL", attribute3: "HIGH RANGE"),
        Artist(name: "JISOO", attribute1: "WARM TONE", attribute2: "BREATHY", attribute3: "MID RANGE"),
        Artist(name: "JENNIE", attribute1: "HUSKY", attribute2: "RELAXED", attribute3: "MID RANGE"),
        Artist(name: "GIRIBOY", attribute1: "RELAXED", attribute2: "UNIQUE TONE", attribute3: "MID-LOW RANGE"),
        Artist(name: "ChungHa", attribute1: "POWERFUL", attribute2: "SHARP", attribute3: "MID-HIGH RANGE")
    ]
    
    func getArtistByName(name: String) -> Artist? {
        let artist = artists.first(where: { $0.name == name })
        
        return artist
    }
    
    func getAttributesByArtist(artist: Artist) -> [String] {
        let attributes: [String] = [artist.attribute1, artist.attribute2, artist.attribute3]
        
        return attributes
    }
    
    // 아래 정보를 ML에서 받아오기
    var artistNames: [String] = ["GIRIBOY", "Jay Park", "JENNIE"] // 임시 정보
    
    var reliabilities: [Int] = [72, 20, 8] // 임시 정보

    func update(with output: VoiceSimilarityOutput) {
        artistNames = output.artistNames
        reliabilities = output.reliabilities
    }
}
