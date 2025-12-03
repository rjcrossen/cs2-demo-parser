
(** Code for demo.proto *)

(* generated from "demo.proto", do not edit *)



(** {2 Types} *)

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


(** {2 Basic values} *)

val default_edemo_commands : unit -> edemo_commands
(** [default_edemo_commands ()] is the default value for type [edemo_commands] *)

val default_cdemo_file_header : 
  ?demo_file_stamp:string ->
  ?patch_version:int32 option ->
  ?server_name:string option ->
  ?client_name:string option ->
  ?map_name:string option ->
  ?game_directory:string option ->
  ?fullpackets_version:int32 option ->
  ?allow_clientside_entities:bool option ->
  ?allow_clientside_particles:bool option ->
  ?addons:string option ->
  ?demo_version_name:string option ->
  ?demo_version_guid:string option ->
  ?build_num:int32 option ->
  ?game:string option ->
  ?server_start_tick:int32 option ->
  unit ->
  cdemo_file_header
(** [default_cdemo_file_header ()] is the default value for type [cdemo_file_header] *)

val default_cgame_info_cdota_game_info_cplayer_info : 
  ?hero_name:string option ->
  ?player_name:string option ->
  ?is_fake_client:bool option ->
  ?steamid:int64 option ->
  ?game_team:int32 option ->
  unit ->
  cgame_info_cdota_game_info_cplayer_info
(** [default_cgame_info_cdota_game_info_cplayer_info ()] is the default value for type [cgame_info_cdota_game_info_cplayer_info] *)

val default_cgame_info_cdota_game_info_chero_select_event : 
  ?is_pick:bool option ->
  ?team:int32 option ->
  ?hero_id:int32 option ->
  unit ->
  cgame_info_cdota_game_info_chero_select_event
(** [default_cgame_info_cdota_game_info_chero_select_event ()] is the default value for type [cgame_info_cdota_game_info_chero_select_event] *)

val default_cgame_info_cdota_game_info : 
  ?match_id:int64 option ->
  ?game_mode:int32 option ->
  ?game_winner:int32 option ->
  ?player_info:cgame_info_cdota_game_info_cplayer_info list ->
  ?leagueid:int32 option ->
  ?picks_bans:cgame_info_cdota_game_info_chero_select_event list ->
  ?radiant_team_id:int32 option ->
  ?dire_team_id:int32 option ->
  ?radiant_team_tag:string option ->
  ?dire_team_tag:string option ->
  ?end_time:int32 option ->
  unit ->
  cgame_info_cdota_game_info
(** [default_cgame_info_cdota_game_info ()] is the default value for type [cgame_info_cdota_game_info] *)

val default_cgame_info_ccsgame_info : 
  ?round_start_ticks:int32 list ->
  unit ->
  cgame_info_ccsgame_info
(** [default_cgame_info_ccsgame_info ()] is the default value for type [cgame_info_ccsgame_info] *)

val default_cgame_info : 
  ?dota:cgame_info_cdota_game_info option ->
  ?cs:cgame_info_ccsgame_info option ->
  unit ->
  cgame_info
(** [default_cgame_info ()] is the default value for type [cgame_info] *)

val default_cdemo_file_info : 
  ?playback_time:float option ->
  ?playback_ticks:int32 option ->
  ?playback_frames:int32 option ->
  ?game_info:cgame_info option ->
  unit ->
  cdemo_file_info
(** [default_cdemo_file_info ()] is the default value for type [cdemo_file_info] *)

val default_cdemo_packet : 
  ?data:bytes option ->
  unit ->
  cdemo_packet
(** [default_cdemo_packet ()] is the default value for type [cdemo_packet] *)

val default_cdemo_string_tables_items_t : 
  ?str:string option ->
  ?data:bytes option ->
  unit ->
  cdemo_string_tables_items_t
(** [default_cdemo_string_tables_items_t ()] is the default value for type [cdemo_string_tables_items_t] *)

val default_cdemo_string_tables_table_t : 
  ?table_name:string option ->
  ?items:cdemo_string_tables_items_t list ->
  ?items_clientside:cdemo_string_tables_items_t list ->
  ?table_flags:int32 option ->
  unit ->
  cdemo_string_tables_table_t
(** [default_cdemo_string_tables_table_t ()] is the default value for type [cdemo_string_tables_table_t] *)

val default_cdemo_string_tables : 
  ?tables:cdemo_string_tables_table_t list ->
  unit ->
  cdemo_string_tables
(** [default_cdemo_string_tables ()] is the default value for type [cdemo_string_tables] *)

val default_cdemo_full_packet : 
  ?string_table:cdemo_string_tables option ->
  ?packet:cdemo_packet option ->
  unit ->
  cdemo_full_packet
(** [default_cdemo_full_packet ()] is the default value for type [cdemo_full_packet] *)

val default_cdemo_save_game : 
  ?data:bytes option ->
  ?steam_id:int64 option ->
  ?signature:int64 option ->
  ?version:int32 option ->
  unit ->
  cdemo_save_game
(** [default_cdemo_save_game ()] is the default value for type [cdemo_save_game] *)

val default_cdemo_sync_tick : unit
(** [default_cdemo_sync_tick ()] is the default value for type [cdemo_sync_tick] *)

val default_cdemo_console_cmd : 
  ?cmdstring:string option ->
  unit ->
  cdemo_console_cmd
(** [default_cdemo_console_cmd ()] is the default value for type [cdemo_console_cmd] *)

val default_cdemo_send_tables : 
  ?data:bytes option ->
  unit ->
  cdemo_send_tables
(** [default_cdemo_send_tables ()] is the default value for type [cdemo_send_tables] *)

val default_cdemo_class_info_class_t : 
  ?class_id:int32 option ->
  ?network_name:string option ->
  ?table_name:string option ->
  unit ->
  cdemo_class_info_class_t
(** [default_cdemo_class_info_class_t ()] is the default value for type [cdemo_class_info_class_t] *)

val default_cdemo_class_info : 
  ?classes:cdemo_class_info_class_t list ->
  unit ->
  cdemo_class_info
(** [default_cdemo_class_info ()] is the default value for type [cdemo_class_info] *)

val default_cdemo_custom_data : 
  ?callback_index:int32 option ->
  ?data:bytes option ->
  unit ->
  cdemo_custom_data
(** [default_cdemo_custom_data ()] is the default value for type [cdemo_custom_data] *)

val default_cdemo_custom_data_callbacks : 
  ?save_id:string list ->
  unit ->
  cdemo_custom_data_callbacks
(** [default_cdemo_custom_data_callbacks ()] is the default value for type [cdemo_custom_data_callbacks] *)

val default_cdemo_animation_header : 
  ?entity_id:int32 option ->
  ?tick:int32 option ->
  ?data:bytes option ->
  unit ->
  cdemo_animation_header
(** [default_cdemo_animation_header ()] is the default value for type [cdemo_animation_header] *)

val default_cdemo_animation_data : 
  ?entity_id:int32 option ->
  ?start_tick:int32 option ->
  ?end_tick:int32 option ->
  ?data:bytes option ->
  ?data_checksum:int64 option ->
  unit ->
  cdemo_animation_data
(** [default_cdemo_animation_data ()] is the default value for type [cdemo_animation_data] *)

val default_cdemo_stop : unit
(** [default_cdemo_stop ()] is the default value for type [cdemo_stop] *)

val default_cdemo_user_cmd : 
  ?cmd_number:int32 option ->
  ?data:bytes option ->
  unit ->
  cdemo_user_cmd
(** [default_cdemo_user_cmd ()] is the default value for type [cdemo_user_cmd] *)

val default_cdemo_spawn_groups : 
  ?msgs:bytes list ->
  unit ->
  cdemo_spawn_groups
(** [default_cdemo_spawn_groups ()] is the default value for type [cdemo_spawn_groups] *)

val default_cdemo_recovery_demo_initial_spawn_group_entry : 
  ?spawngrouphandle:int32 option ->
  ?was_created:bool option ->
  unit ->
  cdemo_recovery_demo_initial_spawn_group_entry
(** [default_cdemo_recovery_demo_initial_spawn_group_entry ()] is the default value for type [cdemo_recovery_demo_initial_spawn_group_entry] *)

val default_cdemo_recovery : 
  ?initial_spawn_group:cdemo_recovery_demo_initial_spawn_group_entry option ->
  ?spawn_group_message:bytes option ->
  unit ->
  cdemo_recovery
(** [default_cdemo_recovery ()] is the default value for type [cdemo_recovery] *)


(** {2 Protobuf Encoding} *)

val encode_pb_edemo_commands : edemo_commands -> Pbrt.Encoder.t -> unit
(** [encode_pb_edemo_commands v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_file_header : cdemo_file_header -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_file_header v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cgame_info_cdota_game_info_cplayer_info : cgame_info_cdota_game_info_cplayer_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cgame_info_cdota_game_info_cplayer_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cgame_info_cdota_game_info_chero_select_event : cgame_info_cdota_game_info_chero_select_event -> Pbrt.Encoder.t -> unit
(** [encode_pb_cgame_info_cdota_game_info_chero_select_event v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cgame_info_cdota_game_info : cgame_info_cdota_game_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cgame_info_cdota_game_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cgame_info_ccsgame_info : cgame_info_ccsgame_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cgame_info_ccsgame_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cgame_info : cgame_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cgame_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_file_info : cdemo_file_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_file_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_packet : cdemo_packet -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_packet v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_string_tables_items_t : cdemo_string_tables_items_t -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_string_tables_items_t v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_string_tables_table_t : cdemo_string_tables_table_t -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_string_tables_table_t v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_string_tables : cdemo_string_tables -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_string_tables v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_full_packet : cdemo_full_packet -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_full_packet v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_save_game : cdemo_save_game -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_save_game v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_sync_tick : cdemo_sync_tick -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_sync_tick v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_console_cmd : cdemo_console_cmd -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_console_cmd v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_send_tables : cdemo_send_tables -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_send_tables v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_class_info_class_t : cdemo_class_info_class_t -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_class_info_class_t v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_class_info : cdemo_class_info -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_class_info v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_custom_data : cdemo_custom_data -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_custom_data v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_custom_data_callbacks : cdemo_custom_data_callbacks -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_custom_data_callbacks v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_animation_header : cdemo_animation_header -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_animation_header v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_animation_data : cdemo_animation_data -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_animation_data v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_stop : cdemo_stop -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_stop v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_user_cmd : cdemo_user_cmd -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_user_cmd v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_spawn_groups : cdemo_spawn_groups -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_spawn_groups v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_recovery_demo_initial_spawn_group_entry : cdemo_recovery_demo_initial_spawn_group_entry -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_recovery_demo_initial_spawn_group_entry v encoder] encodes [v] with the given [encoder] *)

val encode_pb_cdemo_recovery : cdemo_recovery -> Pbrt.Encoder.t -> unit
(** [encode_pb_cdemo_recovery v encoder] encodes [v] with the given [encoder] *)


(** {2 Protobuf Decoding} *)

val decode_pb_edemo_commands : Pbrt.Decoder.t -> edemo_commands
(** [decode_pb_edemo_commands decoder] decodes a [edemo_commands] binary value from [decoder] *)

val decode_pb_cdemo_file_header : Pbrt.Decoder.t -> cdemo_file_header
(** [decode_pb_cdemo_file_header decoder] decodes a [cdemo_file_header] binary value from [decoder] *)

val decode_pb_cgame_info_cdota_game_info_cplayer_info : Pbrt.Decoder.t -> cgame_info_cdota_game_info_cplayer_info
(** [decode_pb_cgame_info_cdota_game_info_cplayer_info decoder] decodes a [cgame_info_cdota_game_info_cplayer_info] binary value from [decoder] *)

val decode_pb_cgame_info_cdota_game_info_chero_select_event : Pbrt.Decoder.t -> cgame_info_cdota_game_info_chero_select_event
(** [decode_pb_cgame_info_cdota_game_info_chero_select_event decoder] decodes a [cgame_info_cdota_game_info_chero_select_event] binary value from [decoder] *)

val decode_pb_cgame_info_cdota_game_info : Pbrt.Decoder.t -> cgame_info_cdota_game_info
(** [decode_pb_cgame_info_cdota_game_info decoder] decodes a [cgame_info_cdota_game_info] binary value from [decoder] *)

val decode_pb_cgame_info_ccsgame_info : Pbrt.Decoder.t -> cgame_info_ccsgame_info
(** [decode_pb_cgame_info_ccsgame_info decoder] decodes a [cgame_info_ccsgame_info] binary value from [decoder] *)

val decode_pb_cgame_info : Pbrt.Decoder.t -> cgame_info
(** [decode_pb_cgame_info decoder] decodes a [cgame_info] binary value from [decoder] *)

val decode_pb_cdemo_file_info : Pbrt.Decoder.t -> cdemo_file_info
(** [decode_pb_cdemo_file_info decoder] decodes a [cdemo_file_info] binary value from [decoder] *)

val decode_pb_cdemo_packet : Pbrt.Decoder.t -> cdemo_packet
(** [decode_pb_cdemo_packet decoder] decodes a [cdemo_packet] binary value from [decoder] *)

val decode_pb_cdemo_string_tables_items_t : Pbrt.Decoder.t -> cdemo_string_tables_items_t
(** [decode_pb_cdemo_string_tables_items_t decoder] decodes a [cdemo_string_tables_items_t] binary value from [decoder] *)

val decode_pb_cdemo_string_tables_table_t : Pbrt.Decoder.t -> cdemo_string_tables_table_t
(** [decode_pb_cdemo_string_tables_table_t decoder] decodes a [cdemo_string_tables_table_t] binary value from [decoder] *)

val decode_pb_cdemo_string_tables : Pbrt.Decoder.t -> cdemo_string_tables
(** [decode_pb_cdemo_string_tables decoder] decodes a [cdemo_string_tables] binary value from [decoder] *)

val decode_pb_cdemo_full_packet : Pbrt.Decoder.t -> cdemo_full_packet
(** [decode_pb_cdemo_full_packet decoder] decodes a [cdemo_full_packet] binary value from [decoder] *)

val decode_pb_cdemo_save_game : Pbrt.Decoder.t -> cdemo_save_game
(** [decode_pb_cdemo_save_game decoder] decodes a [cdemo_save_game] binary value from [decoder] *)

val decode_pb_cdemo_sync_tick : Pbrt.Decoder.t -> cdemo_sync_tick
(** [decode_pb_cdemo_sync_tick decoder] decodes a [cdemo_sync_tick] binary value from [decoder] *)

val decode_pb_cdemo_console_cmd : Pbrt.Decoder.t -> cdemo_console_cmd
(** [decode_pb_cdemo_console_cmd decoder] decodes a [cdemo_console_cmd] binary value from [decoder] *)

val decode_pb_cdemo_send_tables : Pbrt.Decoder.t -> cdemo_send_tables
(** [decode_pb_cdemo_send_tables decoder] decodes a [cdemo_send_tables] binary value from [decoder] *)

val decode_pb_cdemo_class_info_class_t : Pbrt.Decoder.t -> cdemo_class_info_class_t
(** [decode_pb_cdemo_class_info_class_t decoder] decodes a [cdemo_class_info_class_t] binary value from [decoder] *)

val decode_pb_cdemo_class_info : Pbrt.Decoder.t -> cdemo_class_info
(** [decode_pb_cdemo_class_info decoder] decodes a [cdemo_class_info] binary value from [decoder] *)

val decode_pb_cdemo_custom_data : Pbrt.Decoder.t -> cdemo_custom_data
(** [decode_pb_cdemo_custom_data decoder] decodes a [cdemo_custom_data] binary value from [decoder] *)

val decode_pb_cdemo_custom_data_callbacks : Pbrt.Decoder.t -> cdemo_custom_data_callbacks
(** [decode_pb_cdemo_custom_data_callbacks decoder] decodes a [cdemo_custom_data_callbacks] binary value from [decoder] *)

val decode_pb_cdemo_animation_header : Pbrt.Decoder.t -> cdemo_animation_header
(** [decode_pb_cdemo_animation_header decoder] decodes a [cdemo_animation_header] binary value from [decoder] *)

val decode_pb_cdemo_animation_data : Pbrt.Decoder.t -> cdemo_animation_data
(** [decode_pb_cdemo_animation_data decoder] decodes a [cdemo_animation_data] binary value from [decoder] *)

val decode_pb_cdemo_stop : Pbrt.Decoder.t -> cdemo_stop
(** [decode_pb_cdemo_stop decoder] decodes a [cdemo_stop] binary value from [decoder] *)

val decode_pb_cdemo_user_cmd : Pbrt.Decoder.t -> cdemo_user_cmd
(** [decode_pb_cdemo_user_cmd decoder] decodes a [cdemo_user_cmd] binary value from [decoder] *)

val decode_pb_cdemo_spawn_groups : Pbrt.Decoder.t -> cdemo_spawn_groups
(** [decode_pb_cdemo_spawn_groups decoder] decodes a [cdemo_spawn_groups] binary value from [decoder] *)

val decode_pb_cdemo_recovery_demo_initial_spawn_group_entry : Pbrt.Decoder.t -> cdemo_recovery_demo_initial_spawn_group_entry
(** [decode_pb_cdemo_recovery_demo_initial_spawn_group_entry decoder] decodes a [cdemo_recovery_demo_initial_spawn_group_entry] binary value from [decoder] *)

val decode_pb_cdemo_recovery : Pbrt.Decoder.t -> cdemo_recovery
(** [decode_pb_cdemo_recovery decoder] decodes a [cdemo_recovery] binary value from [decoder] *)
