import "package:sky_dive/core/network/index.dart";
import "package:sky_dive/features/flights/data/dto/index.dart";

/// 航班与名单数据源（BB `management/flights*`、`flight-staff`、`participations`）。
class FlightsRemoteDataSource {
  const FlightsRemoteDataSource(this._client);

  final DioClient _client;

  static const String _flights = "management/flights";
  static const String _flightStaff = "management/flight-staff";
  static const String _participations = "management/participations";
  static const String _memberParticipations =
      "management/member-participations";
  static const String _options = "management/options";

  static String _flight(String id) => "$_flights/$id";
  static String _roster(String id) => "${_flight(id)}/roster";

  Future<List<dynamic>> flights({required String from, required String to}) =>
      _client.get<List<dynamic>>(
        _flights,
        query: <String, dynamic>{"from": from, "to": to},
      );

  Future<Map<String, dynamic>> flight(String id) =>
      _client.get<Map<String, dynamic>>(_flight(id));

  Future<Map<String, dynamic>> createFlight(FlightFormDto body) =>
      _client.post<Map<String, dynamic>>(_flights, data: body.toJson());

  Future<Map<String, dynamic>> updateFlight(String id, FlightFormDto body) =>
      _client.put<Map<String, dynamic>>(_flight(id), data: body.toJson());

  Future<void> deleteFlight(String id, MutationDto body) async {
    await _client.delete<dynamic>(_flight(id), data: body.toJson());
  }

  /// 地点（`locations`）或机型（`aircraft`）。
  Future<List<dynamic>> options(String kind) =>
      _client.get<List<dynamic>>("$_options/$kind");

  Future<Map<String, dynamic>> roster(String flightId) =>
      _client.get<Map<String, dynamic>>(_roster(flightId));

  Future<Map<String, dynamic>> saveRoster(
    String flightId,
    RosterFormDto body,
  ) =>
      _client.put<Map<String, dynamic>>(_roster(flightId), data: body.toJson());

  Future<Map<String, dynamic>> formTeam(String flightId, TeamFormDto body) =>
      _client.put<Map<String, dynamic>>(
        "${_flight(flightId)}/teams",
        data: body.toJson(),
      );

  Future<Map<String, dynamic>> dissolveTeam(
    String flightId,
    String teamId,
    MutationDto body,
  ) => _client.put<Map<String, dynamic>>(
    "${_flight(flightId)}/teams/$teamId/dissolve",
    data: body.toJson(),
  );

  Future<Map<String, dynamic>> deleteMember(
    String flightId,
    String memberId,
    MutationDto body,
  ) => _client.delete<Map<String, dynamic>>(
    "${_flight(flightId)}/members/$memberId",
    data: body.toJson(),
  );

  Future<Map<String, dynamic>> transition(String flightId, PhaseFormDto body) =>
      _client.put<Map<String, dynamic>>(
        "${_flight(flightId)}/phase",
        data: body.toJson(),
      );

  Future<Map<String, dynamic>> reopen(String flightId, MutationDto body) =>
      _client.put<Map<String, dynamic>>(
        "${_flight(flightId)}/reopen",
        data: body.toJson(),
      );

  Future<List<dynamic>> flightStaff(String day) => _client.get<List<dynamic>>(
    _flightStaff,
    query: <String, dynamic>{"day": day},
  );

  Future<List<dynamic>> mainParachutes(String flightId) =>
      _client.get<List<dynamic>>("${_flight(flightId)}/main-parachutes");

  Future<Map<String, dynamic>> visitorParticipations({
    required String day,
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    _participations,
    query: <String, dynamic>{
      "day": day,
      "readyOnly": true,
      "page": page,
      "size": size,
    },
  );

  Future<Map<String, dynamic>> memberParticipations({
    required String day,
    required int page,
    required int size,
  }) => _client.get<Map<String, dynamic>>(
    _memberParticipations,
    query: <String, dynamic>{"day": day, "page": page, "size": size},
  );
}
