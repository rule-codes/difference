import Cardinal
import Magnitude
import Polarity

#if !hasFeature(Embedded)
    extension Difference: Swift::Codable {

        private enum CodingKeys: String, CodingKey {
            case polarity
            case magnitude
        }

        public init(from decoder: any Decoder) throws {
            let values = try decoder.container(keyedBy: CodingKeys.self)
            let magnitude = Magnitude(Cardinal(try values.decode(UInt.self, forKey: .magnitude)))
            guard UInt(magnitude.value) == 0 else {
                self.init(
                    polarity: try values.decode(Polarity.self, forKey: .polarity),
                    magnitude: magnitude
                )
                return
            }
            guard try !values.contains(.polarity) || values.decode(Polarity?.self, forKey: .polarity) == nil else {
                throw DecodingError.dataCorruptedError(
                    forKey: .polarity,
                    in: values,
                    debugDescription: "Difference polarity must be nil when magnitude is zero"
                )
            }
            self = .positive(magnitude)
        }

        public func encode(to encoder: any Encoder) throws {
            var values = encoder.container(keyedBy: CodingKeys.self)
            if let polarity {
                try values.encode(polarity, forKey: .polarity)
            }
            try values.encode(UInt(magnitude.value), forKey: .magnitude)
        }
    }
#endif
