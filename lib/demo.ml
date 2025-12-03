[@@@ocaml.warning "-27-30-39-44"]

type edemo_commands =
  | Dem_error 
  | Dem_stop 
  | Dem_file_header 
  | Dem_file_info 
  | Dem_sync_tick 
  | Dem_send_tables 
  | Dem_class_info 
  | Dem_string_tables 
  | Dem_packet 
  | Dem_signon_packet 
  | Dem_console_cmd 
  | Dem_custom_data 
  | Dem_custom_data_callbacks 
  | Dem_user_cmd 
  | Dem_full_packet 
  | Dem_save_game 
  | Dem_spawn_groups 
  | Dem_animation_data 
  | Dem_animation_header 
  | Dem_recovery 
  | Dem_max 
  | Dem_is_compressed 

type cdemo_file_header = {
  demo_file_stamp : string;
  patch_version : int32 option;
  server_name : string option;
  client_name : string option;
  map_name : string option;
  game_directory : string option;
  fullpackets_version : int32 option;
  allow_clientside_entities : bool option;
  allow_clientside_particles : bool option;
  addons : string option;
  demo_version_name : string option;
  demo_version_guid : string option;
  build_num : int32 option;
  game : string option;
  server_start_tick : int32 option;
}

type cgame_info_cdota_game_info_cplayer_info = {
  hero_name : string option;
  player_name : string option;
  is_fake_client : bool option;
  steamid : int64 option;
  game_team : int32 option;
}

type cgame_info_cdota_game_info_chero_select_event = {
  is_pick : bool option;
  team : int32 option;
  hero_id : int32 option;
}

type cgame_info_cdota_game_info = {
  match_id : int64 option;
  game_mode : int32 option;
  game_winner : int32 option;
  player_info : cgame_info_cdota_game_info_cplayer_info list;
  leagueid : int32 option;
  picks_bans : cgame_info_cdota_game_info_chero_select_event list;
  radiant_team_id : int32 option;
  dire_team_id : int32 option;
  radiant_team_tag : string option;
  dire_team_tag : string option;
  end_time : int32 option;
}

type cgame_info_ccsgame_info = {
  round_start_ticks : int32 list;
}

type cgame_info = {
  dota : cgame_info_cdota_game_info option;
  cs : cgame_info_ccsgame_info option;
}

type cdemo_file_info = {
  playback_time : float option;
  playback_ticks : int32 option;
  playback_frames : int32 option;
  game_info : cgame_info option;
}

type cdemo_packet = {
  data : bytes option;
}

type cdemo_string_tables_items_t = {
  str : string option;
  data : bytes option;
}

type cdemo_string_tables_table_t = {
  table_name : string option;
  items : cdemo_string_tables_items_t list;
  items_clientside : cdemo_string_tables_items_t list;
  table_flags : int32 option;
}

type cdemo_string_tables = {
  tables : cdemo_string_tables_table_t list;
}

type cdemo_full_packet = {
  string_table : cdemo_string_tables option;
  packet : cdemo_packet option;
}

type cdemo_save_game = {
  data : bytes option;
  steam_id : int64 option;
  signature : int64 option;
  version : int32 option;
}

type cdemo_sync_tick = unit

type cdemo_console_cmd = {
  cmdstring : string option;
}

type cdemo_send_tables = {
  data : bytes option;
}

type cdemo_class_info_class_t = {
  class_id : int32 option;
  network_name : string option;
  table_name : string option;
}

type cdemo_class_info = {
  classes : cdemo_class_info_class_t list;
}

type cdemo_custom_data = {
  callback_index : int32 option;
  data : bytes option;
}

type cdemo_custom_data_callbacks = {
  save_id : string list;
}

type cdemo_animation_header = {
  entity_id : int32 option;
  tick : int32 option;
  data : bytes option;
}

type cdemo_animation_data = {
  entity_id : int32 option;
  start_tick : int32 option;
  end_tick : int32 option;
  data : bytes option;
  data_checksum : int64 option;
}

type cdemo_stop = unit

type cdemo_user_cmd = {
  cmd_number : int32 option;
  data : bytes option;
}

type cdemo_spawn_groups = {
  msgs : bytes list;
}

type cdemo_recovery_demo_initial_spawn_group_entry = {
  spawngrouphandle : int32 option;
  was_created : bool option;
}

type cdemo_recovery = {
  initial_spawn_group : cdemo_recovery_demo_initial_spawn_group_entry option;
  spawn_group_message : bytes option;
}

let rec default_edemo_commands () = (Dem_error:edemo_commands)

let rec default_cdemo_file_header 
  ?demo_file_stamp:((demo_file_stamp:string) = "")
  ?patch_version:((patch_version:int32 option) = None)
  ?server_name:((server_name:string option) = None)
  ?client_name:((client_name:string option) = None)
  ?map_name:((map_name:string option) = None)
  ?game_directory:((game_directory:string option) = None)
  ?fullpackets_version:((fullpackets_version:int32 option) = None)
  ?allow_clientside_entities:((allow_clientside_entities:bool option) = None)
  ?allow_clientside_particles:((allow_clientside_particles:bool option) = None)
  ?addons:((addons:string option) = None)
  ?demo_version_name:((demo_version_name:string option) = None)
  ?demo_version_guid:((demo_version_guid:string option) = None)
  ?build_num:((build_num:int32 option) = None)
  ?game:((game:string option) = None)
  ?server_start_tick:((server_start_tick:int32 option) = None)
  () : cdemo_file_header  = {
  demo_file_stamp;
  patch_version;
  server_name;
  client_name;
  map_name;
  game_directory;
  fullpackets_version;
  allow_clientside_entities;
  allow_clientside_particles;
  addons;
  demo_version_name;
  demo_version_guid;
  build_num;
  game;
  server_start_tick;
}

let rec default_cgame_info_cdota_game_info_cplayer_info 
  ?hero_name:((hero_name:string option) = None)
  ?player_name:((player_name:string option) = None)
  ?is_fake_client:((is_fake_client:bool option) = None)
  ?steamid:((steamid:int64 option) = None)
  ?game_team:((game_team:int32 option) = None)
  () : cgame_info_cdota_game_info_cplayer_info  = {
  hero_name;
  player_name;
  is_fake_client;
  steamid;
  game_team;
}

let rec default_cgame_info_cdota_game_info_chero_select_event 
  ?is_pick:((is_pick:bool option) = None)
  ?team:((team:int32 option) = None)
  ?hero_id:((hero_id:int32 option) = None)
  () : cgame_info_cdota_game_info_chero_select_event  = {
  is_pick;
  team;
  hero_id;
}

let rec default_cgame_info_cdota_game_info 
  ?match_id:((match_id:int64 option) = None)
  ?game_mode:((game_mode:int32 option) = None)
  ?game_winner:((game_winner:int32 option) = None)
  ?player_info:((player_info:cgame_info_cdota_game_info_cplayer_info list) = [])
  ?leagueid:((leagueid:int32 option) = None)
  ?picks_bans:((picks_bans:cgame_info_cdota_game_info_chero_select_event list) = [])
  ?radiant_team_id:((radiant_team_id:int32 option) = None)
  ?dire_team_id:((dire_team_id:int32 option) = None)
  ?radiant_team_tag:((radiant_team_tag:string option) = None)
  ?dire_team_tag:((dire_team_tag:string option) = None)
  ?end_time:((end_time:int32 option) = None)
  () : cgame_info_cdota_game_info  = {
  match_id;
  game_mode;
  game_winner;
  player_info;
  leagueid;
  picks_bans;
  radiant_team_id;
  dire_team_id;
  radiant_team_tag;
  dire_team_tag;
  end_time;
}

let rec default_cgame_info_ccsgame_info 
  ?round_start_ticks:((round_start_ticks:int32 list) = [])
  () : cgame_info_ccsgame_info  = {
  round_start_ticks;
}

let rec default_cgame_info 
  ?dota:((dota:cgame_info_cdota_game_info option) = None)
  ?cs:((cs:cgame_info_ccsgame_info option) = None)
  () : cgame_info  = {
  dota;
  cs;
}

let rec default_cdemo_file_info 
  ?playback_time:((playback_time:float option) = None)
  ?playback_ticks:((playback_ticks:int32 option) = None)
  ?playback_frames:((playback_frames:int32 option) = None)
  ?game_info:((game_info:cgame_info option) = None)
  () : cdemo_file_info  = {
  playback_time;
  playback_ticks;
  playback_frames;
  game_info;
}

let rec default_cdemo_packet 
  ?data:((data:bytes option) = None)
  () : cdemo_packet  = {
  data;
}

let rec default_cdemo_string_tables_items_t 
  ?str:((str:string option) = None)
  ?data:((data:bytes option) = None)
  () : cdemo_string_tables_items_t  = {
  str;
  data;
}

let rec default_cdemo_string_tables_table_t 
  ?table_name:((table_name:string option) = None)
  ?items:((items:cdemo_string_tables_items_t list) = [])
  ?items_clientside:((items_clientside:cdemo_string_tables_items_t list) = [])
  ?table_flags:((table_flags:int32 option) = None)
  () : cdemo_string_tables_table_t  = {
  table_name;
  items;
  items_clientside;
  table_flags;
}

let rec default_cdemo_string_tables 
  ?tables:((tables:cdemo_string_tables_table_t list) = [])
  () : cdemo_string_tables  = {
  tables;
}

let rec default_cdemo_full_packet 
  ?string_table:((string_table:cdemo_string_tables option) = None)
  ?packet:((packet:cdemo_packet option) = None)
  () : cdemo_full_packet  = {
  string_table;
  packet;
}

let rec default_cdemo_save_game 
  ?data:((data:bytes option) = None)
  ?steam_id:((steam_id:int64 option) = None)
  ?signature:((signature:int64 option) = None)
  ?version:((version:int32 option) = None)
  () : cdemo_save_game  = {
  data;
  steam_id;
  signature;
  version;
}

let rec default_cdemo_sync_tick = ()

let rec default_cdemo_console_cmd 
  ?cmdstring:((cmdstring:string option) = None)
  () : cdemo_console_cmd  = {
  cmdstring;
}

let rec default_cdemo_send_tables 
  ?data:((data:bytes option) = None)
  () : cdemo_send_tables  = {
  data;
}

let rec default_cdemo_class_info_class_t 
  ?class_id:((class_id:int32 option) = None)
  ?network_name:((network_name:string option) = None)
  ?table_name:((table_name:string option) = None)
  () : cdemo_class_info_class_t  = {
  class_id;
  network_name;
  table_name;
}

let rec default_cdemo_class_info 
  ?classes:((classes:cdemo_class_info_class_t list) = [])
  () : cdemo_class_info  = {
  classes;
}

let rec default_cdemo_custom_data 
  ?callback_index:((callback_index:int32 option) = None)
  ?data:((data:bytes option) = None)
  () : cdemo_custom_data  = {
  callback_index;
  data;
}

let rec default_cdemo_custom_data_callbacks 
  ?save_id:((save_id:string list) = [])
  () : cdemo_custom_data_callbacks  = {
  save_id;
}

let rec default_cdemo_animation_header 
  ?entity_id:((entity_id:int32 option) = None)
  ?tick:((tick:int32 option) = None)
  ?data:((data:bytes option) = None)
  () : cdemo_animation_header  = {
  entity_id;
  tick;
  data;
}

let rec default_cdemo_animation_data 
  ?entity_id:((entity_id:int32 option) = None)
  ?start_tick:((start_tick:int32 option) = None)
  ?end_tick:((end_tick:int32 option) = None)
  ?data:((data:bytes option) = None)
  ?data_checksum:((data_checksum:int64 option) = None)
  () : cdemo_animation_data  = {
  entity_id;
  start_tick;
  end_tick;
  data;
  data_checksum;
}

let rec default_cdemo_stop = ()

let rec default_cdemo_user_cmd 
  ?cmd_number:((cmd_number:int32 option) = None)
  ?data:((data:bytes option) = None)
  () : cdemo_user_cmd  = {
  cmd_number;
  data;
}

let rec default_cdemo_spawn_groups 
  ?msgs:((msgs:bytes list) = [])
  () : cdemo_spawn_groups  = {
  msgs;
}

let rec default_cdemo_recovery_demo_initial_spawn_group_entry 
  ?spawngrouphandle:((spawngrouphandle:int32 option) = None)
  ?was_created:((was_created:bool option) = None)
  () : cdemo_recovery_demo_initial_spawn_group_entry  = {
  spawngrouphandle;
  was_created;
}

let rec default_cdemo_recovery 
  ?initial_spawn_group:((initial_spawn_group:cdemo_recovery_demo_initial_spawn_group_entry option) = None)
  ?spawn_group_message:((spawn_group_message:bytes option) = None)
  () : cdemo_recovery  = {
  initial_spawn_group;
  spawn_group_message;
}

type cdemo_file_header_mutable = {
  mutable demo_file_stamp : string;
  mutable patch_version : int32 option;
  mutable server_name : string option;
  mutable client_name : string option;
  mutable map_name : string option;
  mutable game_directory : string option;
  mutable fullpackets_version : int32 option;
  mutable allow_clientside_entities : bool option;
  mutable allow_clientside_particles : bool option;
  mutable addons : string option;
  mutable demo_version_name : string option;
  mutable demo_version_guid : string option;
  mutable build_num : int32 option;
  mutable game : string option;
  mutable server_start_tick : int32 option;
}

let default_cdemo_file_header_mutable () : cdemo_file_header_mutable = {
  demo_file_stamp = "";
  patch_version = None;
  server_name = None;
  client_name = None;
  map_name = None;
  game_directory = None;
  fullpackets_version = None;
  allow_clientside_entities = None;
  allow_clientside_particles = None;
  addons = None;
  demo_version_name = None;
  demo_version_guid = None;
  build_num = None;
  game = None;
  server_start_tick = None;
}

type cgame_info_cdota_game_info_cplayer_info_mutable = {
  mutable hero_name : string option;
  mutable player_name : string option;
  mutable is_fake_client : bool option;
  mutable steamid : int64 option;
  mutable game_team : int32 option;
}

let default_cgame_info_cdota_game_info_cplayer_info_mutable () : cgame_info_cdota_game_info_cplayer_info_mutable = {
  hero_name = None;
  player_name = None;
  is_fake_client = None;
  steamid = None;
  game_team = None;
}

type cgame_info_cdota_game_info_chero_select_event_mutable = {
  mutable is_pick : bool option;
  mutable team : int32 option;
  mutable hero_id : int32 option;
}

let default_cgame_info_cdota_game_info_chero_select_event_mutable () : cgame_info_cdota_game_info_chero_select_event_mutable = {
  is_pick = None;
  team = None;
  hero_id = None;
}

type cgame_info_cdota_game_info_mutable = {
  mutable match_id : int64 option;
  mutable game_mode : int32 option;
  mutable game_winner : int32 option;
  mutable player_info : cgame_info_cdota_game_info_cplayer_info list;
  mutable leagueid : int32 option;
  mutable picks_bans : cgame_info_cdota_game_info_chero_select_event list;
  mutable radiant_team_id : int32 option;
  mutable dire_team_id : int32 option;
  mutable radiant_team_tag : string option;
  mutable dire_team_tag : string option;
  mutable end_time : int32 option;
}

let default_cgame_info_cdota_game_info_mutable () : cgame_info_cdota_game_info_mutable = {
  match_id = None;
  game_mode = None;
  game_winner = None;
  player_info = [];
  leagueid = None;
  picks_bans = [];
  radiant_team_id = None;
  dire_team_id = None;
  radiant_team_tag = None;
  dire_team_tag = None;
  end_time = None;
}

type cgame_info_ccsgame_info_mutable = {
  mutable round_start_ticks : int32 list;
}

let default_cgame_info_ccsgame_info_mutable () : cgame_info_ccsgame_info_mutable = {
  round_start_ticks = [];
}

type cgame_info_mutable = {
  mutable dota : cgame_info_cdota_game_info option;
  mutable cs : cgame_info_ccsgame_info option;
}

let default_cgame_info_mutable () : cgame_info_mutable = {
  dota = None;
  cs = None;
}

type cdemo_file_info_mutable = {
  mutable playback_time : float option;
  mutable playback_ticks : int32 option;
  mutable playback_frames : int32 option;
  mutable game_info : cgame_info option;
}

let default_cdemo_file_info_mutable () : cdemo_file_info_mutable = {
  playback_time = None;
  playback_ticks = None;
  playback_frames = None;
  game_info = None;
}

type cdemo_packet_mutable = {
  mutable data : bytes option;
}

let default_cdemo_packet_mutable () : cdemo_packet_mutable = {
  data = None;
}

type cdemo_string_tables_items_t_mutable = {
  mutable str : string option;
  mutable data : bytes option;
}

let default_cdemo_string_tables_items_t_mutable () : cdemo_string_tables_items_t_mutable = {
  str = None;
  data = None;
}

type cdemo_string_tables_table_t_mutable = {
  mutable table_name : string option;
  mutable items : cdemo_string_tables_items_t list;
  mutable items_clientside : cdemo_string_tables_items_t list;
  mutable table_flags : int32 option;
}

let default_cdemo_string_tables_table_t_mutable () : cdemo_string_tables_table_t_mutable = {
  table_name = None;
  items = [];
  items_clientside = [];
  table_flags = None;
}

type cdemo_string_tables_mutable = {
  mutable tables : cdemo_string_tables_table_t list;
}

let default_cdemo_string_tables_mutable () : cdemo_string_tables_mutable = {
  tables = [];
}

type cdemo_full_packet_mutable = {
  mutable string_table : cdemo_string_tables option;
  mutable packet : cdemo_packet option;
}

let default_cdemo_full_packet_mutable () : cdemo_full_packet_mutable = {
  string_table = None;
  packet = None;
}

type cdemo_save_game_mutable = {
  mutable data : bytes option;
  mutable steam_id : int64 option;
  mutable signature : int64 option;
  mutable version : int32 option;
}

let default_cdemo_save_game_mutable () : cdemo_save_game_mutable = {
  data = None;
  steam_id = None;
  signature = None;
  version = None;
}

type cdemo_console_cmd_mutable = {
  mutable cmdstring : string option;
}

let default_cdemo_console_cmd_mutable () : cdemo_console_cmd_mutable = {
  cmdstring = None;
}

type cdemo_send_tables_mutable = {
  mutable data : bytes option;
}

let default_cdemo_send_tables_mutable () : cdemo_send_tables_mutable = {
  data = None;
}

type cdemo_class_info_class_t_mutable = {
  mutable class_id : int32 option;
  mutable network_name : string option;
  mutable table_name : string option;
}

let default_cdemo_class_info_class_t_mutable () : cdemo_class_info_class_t_mutable = {
  class_id = None;
  network_name = None;
  table_name = None;
}

type cdemo_class_info_mutable = {
  mutable classes : cdemo_class_info_class_t list;
}

let default_cdemo_class_info_mutable () : cdemo_class_info_mutable = {
  classes = [];
}

type cdemo_custom_data_mutable = {
  mutable callback_index : int32 option;
  mutable data : bytes option;
}

let default_cdemo_custom_data_mutable () : cdemo_custom_data_mutable = {
  callback_index = None;
  data = None;
}

type cdemo_custom_data_callbacks_mutable = {
  mutable save_id : string list;
}

let default_cdemo_custom_data_callbacks_mutable () : cdemo_custom_data_callbacks_mutable = {
  save_id = [];
}

type cdemo_animation_header_mutable = {
  mutable entity_id : int32 option;
  mutable tick : int32 option;
  mutable data : bytes option;
}

let default_cdemo_animation_header_mutable () : cdemo_animation_header_mutable = {
  entity_id = None;
  tick = None;
  data = None;
}

type cdemo_animation_data_mutable = {
  mutable entity_id : int32 option;
  mutable start_tick : int32 option;
  mutable end_tick : int32 option;
  mutable data : bytes option;
  mutable data_checksum : int64 option;
}

let default_cdemo_animation_data_mutable () : cdemo_animation_data_mutable = {
  entity_id = None;
  start_tick = None;
  end_tick = None;
  data = None;
  data_checksum = None;
}

type cdemo_user_cmd_mutable = {
  mutable cmd_number : int32 option;
  mutable data : bytes option;
}

let default_cdemo_user_cmd_mutable () : cdemo_user_cmd_mutable = {
  cmd_number = None;
  data = None;
}

type cdemo_spawn_groups_mutable = {
  mutable msgs : bytes list;
}

let default_cdemo_spawn_groups_mutable () : cdemo_spawn_groups_mutable = {
  msgs = [];
}

type cdemo_recovery_demo_initial_spawn_group_entry_mutable = {
  mutable spawngrouphandle : int32 option;
  mutable was_created : bool option;
}

let default_cdemo_recovery_demo_initial_spawn_group_entry_mutable () : cdemo_recovery_demo_initial_spawn_group_entry_mutable = {
  spawngrouphandle = None;
  was_created = None;
}

type cdemo_recovery_mutable = {
  mutable initial_spawn_group : cdemo_recovery_demo_initial_spawn_group_entry option;
  mutable spawn_group_message : bytes option;
}

let default_cdemo_recovery_mutable () : cdemo_recovery_mutable = {
  initial_spawn_group = None;
  spawn_group_message = None;
}

[@@@ocaml.warning "-27-30-39"]

(** {2 Protobuf Encoding} *)

let rec encode_pb_edemo_commands (v:edemo_commands) encoder =
  match v with
  | Dem_error -> Pbrt.Encoder.int_as_varint (-1) encoder
  | Dem_stop -> Pbrt.Encoder.int_as_varint (0) encoder
  | Dem_file_header -> Pbrt.Encoder.int_as_varint 1 encoder
  | Dem_file_info -> Pbrt.Encoder.int_as_varint 2 encoder
  | Dem_sync_tick -> Pbrt.Encoder.int_as_varint 3 encoder
  | Dem_send_tables -> Pbrt.Encoder.int_as_varint 4 encoder
  | Dem_class_info -> Pbrt.Encoder.int_as_varint 5 encoder
  | Dem_string_tables -> Pbrt.Encoder.int_as_varint 6 encoder
  | Dem_packet -> Pbrt.Encoder.int_as_varint 7 encoder
  | Dem_signon_packet -> Pbrt.Encoder.int_as_varint 8 encoder
  | Dem_console_cmd -> Pbrt.Encoder.int_as_varint 9 encoder
  | Dem_custom_data -> Pbrt.Encoder.int_as_varint 10 encoder
  | Dem_custom_data_callbacks -> Pbrt.Encoder.int_as_varint 11 encoder
  | Dem_user_cmd -> Pbrt.Encoder.int_as_varint 12 encoder
  | Dem_full_packet -> Pbrt.Encoder.int_as_varint 13 encoder
  | Dem_save_game -> Pbrt.Encoder.int_as_varint 14 encoder
  | Dem_spawn_groups -> Pbrt.Encoder.int_as_varint 15 encoder
  | Dem_animation_data -> Pbrt.Encoder.int_as_varint 16 encoder
  | Dem_animation_header -> Pbrt.Encoder.int_as_varint 17 encoder
  | Dem_recovery -> Pbrt.Encoder.int_as_varint 18 encoder
  | Dem_max -> Pbrt.Encoder.int_as_varint 19 encoder
  | Dem_is_compressed -> Pbrt.Encoder.int_as_varint 64 encoder

let rec encode_pb_cdemo_file_header (v:cdemo_file_header) encoder = 
  Pbrt.Encoder.string v.demo_file_stamp encoder;
  Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  begin match v.patch_version with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.server_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.client_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 4 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.map_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 5 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.game_directory with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 6 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.fullpackets_version with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 7 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.allow_clientside_entities with
  | Some x -> 
    Pbrt.Encoder.bool x encoder;
    Pbrt.Encoder.key 8 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.allow_clientside_particles with
  | Some x -> 
    Pbrt.Encoder.bool x encoder;
    Pbrt.Encoder.key 9 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.addons with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 10 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.demo_version_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 11 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.demo_version_guid with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 12 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.build_num with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 13 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.game with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 14 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.server_start_tick with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 15 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cgame_info_cdota_game_info_cplayer_info (v:cgame_info_cdota_game_info_cplayer_info) encoder = 
  begin match v.hero_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.player_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.is_fake_client with
  | Some x -> 
    Pbrt.Encoder.bool x encoder;
    Pbrt.Encoder.key 3 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.steamid with
  | Some x -> 
    Pbrt.Encoder.int64_as_varint x encoder;
    Pbrt.Encoder.key 4 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.game_team with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 5 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cgame_info_cdota_game_info_chero_select_event (v:cgame_info_cdota_game_info_chero_select_event) encoder = 
  begin match v.is_pick with
  | Some x -> 
    Pbrt.Encoder.bool x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.team with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.hero_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 3 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cgame_info_cdota_game_info (v:cgame_info_cdota_game_info) encoder = 
  begin match v.match_id with
  | Some x -> 
    Pbrt.Encoder.int64_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.game_mode with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.game_winner with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 3 Pbrt.Varint encoder; 
  | None -> ();
  end;
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cgame_info_cdota_game_info_cplayer_info x encoder;
    Pbrt.Encoder.key 4 Pbrt.Bytes encoder; 
  ) v.player_info encoder;
  begin match v.leagueid with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 5 Pbrt.Varint encoder; 
  | None -> ();
  end;
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cgame_info_cdota_game_info_chero_select_event x encoder;
    Pbrt.Encoder.key 6 Pbrt.Bytes encoder; 
  ) v.picks_bans encoder;
  begin match v.radiant_team_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 7 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.dire_team_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 8 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.radiant_team_tag with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 9 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.dire_team_tag with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 10 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.end_time with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 11 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cgame_info_ccsgame_info (v:cgame_info_ccsgame_info) encoder = 
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  ) v.round_start_ticks encoder;
  ()

let rec encode_pb_cgame_info (v:cgame_info) encoder = 
  begin match v.dota with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cgame_info_cdota_game_info x encoder;
    Pbrt.Encoder.key 4 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.cs with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cgame_info_ccsgame_info x encoder;
    Pbrt.Encoder.key 5 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_file_info (v:cdemo_file_info) encoder = 
  begin match v.playback_time with
  | Some x -> 
    Pbrt.Encoder.float_as_bits32 x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bits32 encoder; 
  | None -> ();
  end;
  begin match v.playback_ticks with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.playback_frames with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 3 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.game_info with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cgame_info x encoder;
    Pbrt.Encoder.key 4 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_packet (v:cdemo_packet) encoder = 
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_string_tables_items_t (v:cdemo_string_tables_items_t) encoder = 
  begin match v.str with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_string_tables_table_t (v:cdemo_string_tables_table_t) encoder = 
  begin match v.table_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cdemo_string_tables_items_t x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  ) v.items encoder;
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cdemo_string_tables_items_t x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  ) v.items_clientside encoder;
  begin match v.table_flags with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 4 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_string_tables (v:cdemo_string_tables) encoder = 
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cdemo_string_tables_table_t x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  ) v.tables encoder;
  ()

let rec encode_pb_cdemo_full_packet (v:cdemo_full_packet) encoder = 
  begin match v.string_table with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cdemo_string_tables x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.packet with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cdemo_packet x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_save_game (v:cdemo_save_game) encoder = 
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.steam_id with
  | Some x -> 
    Pbrt.Encoder.int64_as_bits64 x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bits64 encoder; 
  | None -> ();
  end;
  begin match v.signature with
  | Some x -> 
    Pbrt.Encoder.int64_as_bits64 x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bits64 encoder; 
  | None -> ();
  end;
  begin match v.version with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 4 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_sync_tick (v:cdemo_sync_tick) encoder = 
()

let rec encode_pb_cdemo_console_cmd (v:cdemo_console_cmd) encoder = 
  begin match v.cmdstring with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_send_tables (v:cdemo_send_tables) encoder = 
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_class_info_class_t (v:cdemo_class_info_class_t) encoder = 
  begin match v.class_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.network_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.table_name with
  | Some x -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_class_info (v:cdemo_class_info) encoder = 
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.nested encode_pb_cdemo_class_info_class_t x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  ) v.classes encoder;
  ()

let rec encode_pb_cdemo_custom_data (v:cdemo_custom_data) encoder = 
  begin match v.callback_index with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_custom_data_callbacks (v:cdemo_custom_data_callbacks) encoder = 
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.string x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  ) v.save_id encoder;
  ()

let rec encode_pb_cdemo_animation_header (v:cdemo_animation_header) encoder = 
  begin match v.entity_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_zigzag x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.tick with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_animation_data (v:cdemo_animation_data) encoder = 
  begin match v.entity_id with
  | Some x -> 
    Pbrt.Encoder.int32_as_zigzag x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.start_tick with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.end_tick with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 3 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 4 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.data_checksum with
  | Some x -> 
    Pbrt.Encoder.int64_as_varint x encoder;
    Pbrt.Encoder.key 5 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_stop (v:cdemo_stop) encoder = 
()

let rec encode_pb_cdemo_user_cmd (v:cdemo_user_cmd) encoder = 
  begin match v.cmd_number with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.data with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_spawn_groups (v:cdemo_spawn_groups) encoder = 
  Pbrt.List_util.rev_iter_with (fun x encoder -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 3 Pbrt.Bytes encoder; 
  ) v.msgs encoder;
  ()

let rec encode_pb_cdemo_recovery_demo_initial_spawn_group_entry (v:cdemo_recovery_demo_initial_spawn_group_entry) encoder = 
  begin match v.spawngrouphandle with
  | Some x -> 
    Pbrt.Encoder.int32_as_varint x encoder;
    Pbrt.Encoder.key 1 Pbrt.Varint encoder; 
  | None -> ();
  end;
  begin match v.was_created with
  | Some x -> 
    Pbrt.Encoder.bool x encoder;
    Pbrt.Encoder.key 2 Pbrt.Varint encoder; 
  | None -> ();
  end;
  ()

let rec encode_pb_cdemo_recovery (v:cdemo_recovery) encoder = 
  begin match v.initial_spawn_group with
  | Some x -> 
    Pbrt.Encoder.nested encode_pb_cdemo_recovery_demo_initial_spawn_group_entry x encoder;
    Pbrt.Encoder.key 1 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  begin match v.spawn_group_message with
  | Some x -> 
    Pbrt.Encoder.bytes x encoder;
    Pbrt.Encoder.key 2 Pbrt.Bytes encoder; 
  | None -> ();
  end;
  ()

[@@@ocaml.warning "-27-30-39"]

(** {2 Protobuf Decoding} *)

let rec decode_pb_edemo_commands d = 
  match Pbrt.Decoder.int_as_varint d with
  | -1 -> (Dem_error:edemo_commands)
  | 0 -> (Dem_stop:edemo_commands)
  | 1 -> (Dem_file_header:edemo_commands)
  | 2 -> (Dem_file_info:edemo_commands)
  | 3 -> (Dem_sync_tick:edemo_commands)
  | 4 -> (Dem_send_tables:edemo_commands)
  | 5 -> (Dem_class_info:edemo_commands)
  | 6 -> (Dem_string_tables:edemo_commands)
  | 7 -> (Dem_packet:edemo_commands)
  | 8 -> (Dem_signon_packet:edemo_commands)
  | 9 -> (Dem_console_cmd:edemo_commands)
  | 10 -> (Dem_custom_data:edemo_commands)
  | 11 -> (Dem_custom_data_callbacks:edemo_commands)
  | 12 -> (Dem_user_cmd:edemo_commands)
  | 13 -> (Dem_full_packet:edemo_commands)
  | 14 -> (Dem_save_game:edemo_commands)
  | 15 -> (Dem_spawn_groups:edemo_commands)
  | 16 -> (Dem_animation_data:edemo_commands)
  | 17 -> (Dem_animation_header:edemo_commands)
  | 18 -> (Dem_recovery:edemo_commands)
  | 19 -> (Dem_max:edemo_commands)
  | 64 -> (Dem_is_compressed:edemo_commands)
  | _ -> Pbrt.Decoder.malformed_variant "edemo_commands"

let rec decode_pb_cdemo_file_header d =
  let v = default_cdemo_file_header_mutable () in
  let continue__= ref true in
  let demo_file_stamp_is_set = ref false in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.demo_file_stamp <- Pbrt.Decoder.string d; demo_file_stamp_is_set := true;
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.patch_version <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(2)" pk
    | Some (3, Pbrt.Bytes) -> begin
      v.server_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(3)" pk
    | Some (4, Pbrt.Bytes) -> begin
      v.client_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(4)" pk
    | Some (5, Pbrt.Bytes) -> begin
      v.map_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (5, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(5)" pk
    | Some (6, Pbrt.Bytes) -> begin
      v.game_directory <- Some (Pbrt.Decoder.string d);
    end
    | Some (6, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(6)" pk
    | Some (7, Pbrt.Varint) -> begin
      v.fullpackets_version <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (7, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(7)" pk
    | Some (8, Pbrt.Varint) -> begin
      v.allow_clientside_entities <- Some (Pbrt.Decoder.bool d);
    end
    | Some (8, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(8)" pk
    | Some (9, Pbrt.Varint) -> begin
      v.allow_clientside_particles <- Some (Pbrt.Decoder.bool d);
    end
    | Some (9, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(9)" pk
    | Some (10, Pbrt.Bytes) -> begin
      v.addons <- Some (Pbrt.Decoder.string d);
    end
    | Some (10, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(10)" pk
    | Some (11, Pbrt.Bytes) -> begin
      v.demo_version_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (11, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(11)" pk
    | Some (12, Pbrt.Bytes) -> begin
      v.demo_version_guid <- Some (Pbrt.Decoder.string d);
    end
    | Some (12, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(12)" pk
    | Some (13, Pbrt.Varint) -> begin
      v.build_num <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (13, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(13)" pk
    | Some (14, Pbrt.Bytes) -> begin
      v.game <- Some (Pbrt.Decoder.string d);
    end
    | Some (14, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(14)" pk
    | Some (15, Pbrt.Varint) -> begin
      v.server_start_tick <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (15, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_header), field(15)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  begin if not !demo_file_stamp_is_set then Pbrt.Decoder.missing_field "demo_file_stamp" end;
  ({
    demo_file_stamp = v.demo_file_stamp;
    patch_version = v.patch_version;
    server_name = v.server_name;
    client_name = v.client_name;
    map_name = v.map_name;
    game_directory = v.game_directory;
    fullpackets_version = v.fullpackets_version;
    allow_clientside_entities = v.allow_clientside_entities;
    allow_clientside_particles = v.allow_clientside_particles;
    addons = v.addons;
    demo_version_name = v.demo_version_name;
    demo_version_guid = v.demo_version_guid;
    build_num = v.build_num;
    game = v.game;
    server_start_tick = v.server_start_tick;
  } : cdemo_file_header)

let rec decode_pb_cgame_info_cdota_game_info_cplayer_info d =
  let v = default_cgame_info_cdota_game_info_cplayer_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.hero_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_cplayer_info), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.player_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_cplayer_info), field(2)" pk
    | Some (3, Pbrt.Varint) -> begin
      v.is_fake_client <- Some (Pbrt.Decoder.bool d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_cplayer_info), field(3)" pk
    | Some (4, Pbrt.Varint) -> begin
      v.steamid <- Some (Pbrt.Decoder.int64_as_varint d);
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_cplayer_info), field(4)" pk
    | Some (5, Pbrt.Varint) -> begin
      v.game_team <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (5, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_cplayer_info), field(5)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    hero_name = v.hero_name;
    player_name = v.player_name;
    is_fake_client = v.is_fake_client;
    steamid = v.steamid;
    game_team = v.game_team;
  } : cgame_info_cdota_game_info_cplayer_info)

let rec decode_pb_cgame_info_cdota_game_info_chero_select_event d =
  let v = default_cgame_info_cdota_game_info_chero_select_event_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.is_pick <- Some (Pbrt.Decoder.bool d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_chero_select_event), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.team <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_chero_select_event), field(2)" pk
    | Some (3, Pbrt.Varint) -> begin
      v.hero_id <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info_chero_select_event), field(3)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    is_pick = v.is_pick;
    team = v.team;
    hero_id = v.hero_id;
  } : cgame_info_cdota_game_info_chero_select_event)

let rec decode_pb_cgame_info_cdota_game_info d =
  let v = default_cgame_info_cdota_game_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.picks_bans <- List.rev v.picks_bans;
      v.player_info <- List.rev v.player_info;
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.match_id <- Some (Pbrt.Decoder.int64_as_varint d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.game_mode <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(2)" pk
    | Some (3, Pbrt.Varint) -> begin
      v.game_winner <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(3)" pk
    | Some (4, Pbrt.Bytes) -> begin
      v.player_info <- (decode_pb_cgame_info_cdota_game_info_cplayer_info (Pbrt.Decoder.nested d)) :: v.player_info;
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(4)" pk
    | Some (5, Pbrt.Varint) -> begin
      v.leagueid <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (5, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(5)" pk
    | Some (6, Pbrt.Bytes) -> begin
      v.picks_bans <- (decode_pb_cgame_info_cdota_game_info_chero_select_event (Pbrt.Decoder.nested d)) :: v.picks_bans;
    end
    | Some (6, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(6)" pk
    | Some (7, Pbrt.Varint) -> begin
      v.radiant_team_id <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (7, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(7)" pk
    | Some (8, Pbrt.Varint) -> begin
      v.dire_team_id <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (8, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(8)" pk
    | Some (9, Pbrt.Bytes) -> begin
      v.radiant_team_tag <- Some (Pbrt.Decoder.string d);
    end
    | Some (9, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(9)" pk
    | Some (10, Pbrt.Bytes) -> begin
      v.dire_team_tag <- Some (Pbrt.Decoder.string d);
    end
    | Some (10, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(10)" pk
    | Some (11, Pbrt.Varint) -> begin
      v.end_time <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (11, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_cdota_game_info), field(11)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    match_id = v.match_id;
    game_mode = v.game_mode;
    game_winner = v.game_winner;
    player_info = v.player_info;
    leagueid = v.leagueid;
    picks_bans = v.picks_bans;
    radiant_team_id = v.radiant_team_id;
    dire_team_id = v.dire_team_id;
    radiant_team_tag = v.radiant_team_tag;
    dire_team_tag = v.dire_team_tag;
    end_time = v.end_time;
  } : cgame_info_cdota_game_info)

let rec decode_pb_cgame_info_ccsgame_info d =
  let v = default_cgame_info_ccsgame_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.round_start_ticks <- List.rev v.round_start_ticks;
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.round_start_ticks <- (Pbrt.Decoder.int32_as_varint d) :: v.round_start_ticks;
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info_ccsgame_info), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    round_start_ticks = v.round_start_ticks;
  } : cgame_info_ccsgame_info)

let rec decode_pb_cgame_info d =
  let v = default_cgame_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (4, Pbrt.Bytes) -> begin
      v.dota <- Some (decode_pb_cgame_info_cdota_game_info (Pbrt.Decoder.nested d));
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info), field(4)" pk
    | Some (5, Pbrt.Bytes) -> begin
      v.cs <- Some (decode_pb_cgame_info_ccsgame_info (Pbrt.Decoder.nested d));
    end
    | Some (5, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cgame_info), field(5)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    dota = v.dota;
    cs = v.cs;
  } : cgame_info)

let rec decode_pb_cdemo_file_info d =
  let v = default_cdemo_file_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bits32) -> begin
      v.playback_time <- Some (Pbrt.Decoder.float_as_bits32 d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_info), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.playback_ticks <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_info), field(2)" pk
    | Some (3, Pbrt.Varint) -> begin
      v.playback_frames <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_info), field(3)" pk
    | Some (4, Pbrt.Bytes) -> begin
      v.game_info <- Some (decode_pb_cgame_info (Pbrt.Decoder.nested d));
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_file_info), field(4)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    playback_time = v.playback_time;
    playback_ticks = v.playback_ticks;
    playback_frames = v.playback_frames;
    game_info = v.game_info;
  } : cdemo_file_info)

let rec decode_pb_cdemo_packet d =
  let v = default_cdemo_packet_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (3, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_packet), field(3)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    data = v.data;
  } : cdemo_packet)

let rec decode_pb_cdemo_string_tables_items_t d =
  let v = default_cdemo_string_tables_items_t_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.str <- Some (Pbrt.Decoder.string d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_items_t), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_items_t), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    str = v.str;
    data = v.data;
  } : cdemo_string_tables_items_t)

let rec decode_pb_cdemo_string_tables_table_t d =
  let v = default_cdemo_string_tables_table_t_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.items_clientside <- List.rev v.items_clientside;
      v.items <- List.rev v.items;
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.table_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_table_t), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.items <- (decode_pb_cdemo_string_tables_items_t (Pbrt.Decoder.nested d)) :: v.items;
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_table_t), field(2)" pk
    | Some (3, Pbrt.Bytes) -> begin
      v.items_clientside <- (decode_pb_cdemo_string_tables_items_t (Pbrt.Decoder.nested d)) :: v.items_clientside;
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_table_t), field(3)" pk
    | Some (4, Pbrt.Varint) -> begin
      v.table_flags <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables_table_t), field(4)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    table_name = v.table_name;
    items = v.items;
    items_clientside = v.items_clientside;
    table_flags = v.table_flags;
  } : cdemo_string_tables_table_t)

let rec decode_pb_cdemo_string_tables d =
  let v = default_cdemo_string_tables_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.tables <- List.rev v.tables;
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.tables <- (decode_pb_cdemo_string_tables_table_t (Pbrt.Decoder.nested d)) :: v.tables;
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_string_tables), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    tables = v.tables;
  } : cdemo_string_tables)

let rec decode_pb_cdemo_full_packet d =
  let v = default_cdemo_full_packet_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.string_table <- Some (decode_pb_cdemo_string_tables (Pbrt.Decoder.nested d));
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_full_packet), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.packet <- Some (decode_pb_cdemo_packet (Pbrt.Decoder.nested d));
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_full_packet), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    string_table = v.string_table;
    packet = v.packet;
  } : cdemo_full_packet)

let rec decode_pb_cdemo_save_game d =
  let v = default_cdemo_save_game_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_save_game), field(1)" pk
    | Some (2, Pbrt.Bits64) -> begin
      v.steam_id <- Some (Pbrt.Decoder.int64_as_bits64 d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_save_game), field(2)" pk
    | Some (3, Pbrt.Bits64) -> begin
      v.signature <- Some (Pbrt.Decoder.int64_as_bits64 d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_save_game), field(3)" pk
    | Some (4, Pbrt.Varint) -> begin
      v.version <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_save_game), field(4)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    data = v.data;
    steam_id = v.steam_id;
    signature = v.signature;
    version = v.version;
  } : cdemo_save_game)

let rec decode_pb_cdemo_sync_tick d =
  match Pbrt.Decoder.key d with
  | None -> ();
  | Some (_, pk) -> 
    Pbrt.Decoder.unexpected_payload "Unexpected fields in empty message(cdemo_sync_tick)" pk

let rec decode_pb_cdemo_console_cmd d =
  let v = default_cdemo_console_cmd_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.cmdstring <- Some (Pbrt.Decoder.string d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_console_cmd), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    cmdstring = v.cmdstring;
  } : cdemo_console_cmd)

let rec decode_pb_cdemo_send_tables d =
  let v = default_cdemo_send_tables_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_send_tables), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    data = v.data;
  } : cdemo_send_tables)

let rec decode_pb_cdemo_class_info_class_t d =
  let v = default_cdemo_class_info_class_t_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.class_id <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_class_info_class_t), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.network_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_class_info_class_t), field(2)" pk
    | Some (3, Pbrt.Bytes) -> begin
      v.table_name <- Some (Pbrt.Decoder.string d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_class_info_class_t), field(3)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    class_id = v.class_id;
    network_name = v.network_name;
    table_name = v.table_name;
  } : cdemo_class_info_class_t)

let rec decode_pb_cdemo_class_info d =
  let v = default_cdemo_class_info_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.classes <- List.rev v.classes;
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.classes <- (decode_pb_cdemo_class_info_class_t (Pbrt.Decoder.nested d)) :: v.classes;
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_class_info), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    classes = v.classes;
  } : cdemo_class_info)

let rec decode_pb_cdemo_custom_data d =
  let v = default_cdemo_custom_data_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.callback_index <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_custom_data), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_custom_data), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    callback_index = v.callback_index;
    data = v.data;
  } : cdemo_custom_data)

let rec decode_pb_cdemo_custom_data_callbacks d =
  let v = default_cdemo_custom_data_callbacks_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.save_id <- List.rev v.save_id;
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.save_id <- (Pbrt.Decoder.string d) :: v.save_id;
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_custom_data_callbacks), field(1)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    save_id = v.save_id;
  } : cdemo_custom_data_callbacks)

let rec decode_pb_cdemo_animation_header d =
  let v = default_cdemo_animation_header_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.entity_id <- Some (Pbrt.Decoder.int32_as_zigzag d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_header), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.tick <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_header), field(2)" pk
    | Some (3, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_header), field(3)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    entity_id = v.entity_id;
    tick = v.tick;
    data = v.data;
  } : cdemo_animation_header)

let rec decode_pb_cdemo_animation_data d =
  let v = default_cdemo_animation_data_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.entity_id <- Some (Pbrt.Decoder.int32_as_zigzag d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_data), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.start_tick <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_data), field(2)" pk
    | Some (3, Pbrt.Varint) -> begin
      v.end_tick <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_data), field(3)" pk
    | Some (4, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (4, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_data), field(4)" pk
    | Some (5, Pbrt.Varint) -> begin
      v.data_checksum <- Some (Pbrt.Decoder.int64_as_varint d);
    end
    | Some (5, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_animation_data), field(5)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    entity_id = v.entity_id;
    start_tick = v.start_tick;
    end_tick = v.end_tick;
    data = v.data;
    data_checksum = v.data_checksum;
  } : cdemo_animation_data)

let rec decode_pb_cdemo_stop d =
  match Pbrt.Decoder.key d with
  | None -> ();
  | Some (_, pk) -> 
    Pbrt.Decoder.unexpected_payload "Unexpected fields in empty message(cdemo_stop)" pk

let rec decode_pb_cdemo_user_cmd d =
  let v = default_cdemo_user_cmd_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.cmd_number <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_user_cmd), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.data <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_user_cmd), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    cmd_number = v.cmd_number;
    data = v.data;
  } : cdemo_user_cmd)

let rec decode_pb_cdemo_spawn_groups d =
  let v = default_cdemo_spawn_groups_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
      v.msgs <- List.rev v.msgs;
    ); continue__ := false
    | Some (3, Pbrt.Bytes) -> begin
      v.msgs <- (Pbrt.Decoder.bytes d) :: v.msgs;
    end
    | Some (3, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_spawn_groups), field(3)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    msgs = v.msgs;
  } : cdemo_spawn_groups)

let rec decode_pb_cdemo_recovery_demo_initial_spawn_group_entry d =
  let v = default_cdemo_recovery_demo_initial_spawn_group_entry_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Varint) -> begin
      v.spawngrouphandle <- Some (Pbrt.Decoder.int32_as_varint d);
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_recovery_demo_initial_spawn_group_entry), field(1)" pk
    | Some (2, Pbrt.Varint) -> begin
      v.was_created <- Some (Pbrt.Decoder.bool d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_recovery_demo_initial_spawn_group_entry), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    spawngrouphandle = v.spawngrouphandle;
    was_created = v.was_created;
  } : cdemo_recovery_demo_initial_spawn_group_entry)

let rec decode_pb_cdemo_recovery d =
  let v = default_cdemo_recovery_mutable () in
  let continue__= ref true in
  while !continue__ do
    match Pbrt.Decoder.key d with
    | None -> (
    ); continue__ := false
    | Some (1, Pbrt.Bytes) -> begin
      v.initial_spawn_group <- Some (decode_pb_cdemo_recovery_demo_initial_spawn_group_entry (Pbrt.Decoder.nested d));
    end
    | Some (1, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_recovery), field(1)" pk
    | Some (2, Pbrt.Bytes) -> begin
      v.spawn_group_message <- Some (Pbrt.Decoder.bytes d);
    end
    | Some (2, pk) -> 
      Pbrt.Decoder.unexpected_payload "Message(cdemo_recovery), field(2)" pk
    | Some (_, payload_kind) -> Pbrt.Decoder.skip d payload_kind
  done;
  ({
    initial_spawn_group = v.initial_spawn_group;
    spawn_group_message = v.spawn_group_message;
  } : cdemo_recovery)
