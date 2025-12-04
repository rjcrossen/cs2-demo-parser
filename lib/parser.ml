open Demo

type demo_command = 
  | Stop
  | FileHeader of cdemo_file_header
  | FileInfo of cdemo_file_info
  | SyncTick
  | SendTables of cdemo_send_tables
  | ClassInfo of cdemo_class_info
  | StringTables of cdemo_string_tables
  | Packet of cdemo_packet
  | SignonPacket of cdemo_packet
  | ConsoleCmd of cdemo_console_cmd
  | CustomData of cdemo_custom_data
  | CustomDataCallbacks of cdemo_custom_data_callbacks
  | UserCmd of cdemo_user_cmd
  | FullPacket of cdemo_full_packet
  | SaveGame of cdemo_save_game
  | SpawnGroups of cdemo_spawn_groups
  | AnimationData of cdemo_animation_data
  | AnimationHeader of cdemo_animation_header
  | Recovery of cdemo_recovery
  | Unknown of int  (* For unrecognized command types *)

let read_varint_from_string str offset = 
  let rec read_byte pos acc shift =
    let byte = Char.code str.[pos] in
    let value = acc lor ((byte land 0x7F) lsl shift) in
    if (byte land 0x80) = 0 then
      (value, pos + 1)
    else
      read_byte (pos + 1) value (shift + 7)
  in
  read_byte offset 0 0

let decode_command cmd_type message_bytes =
  let decoder = Pbrt.Decoder.of_bytes message_bytes in
  match cmd_type with
  | 0 -> Stop
  | 1 -> FileHeader (Demo.decode_pb_cdemo_file_header decoder)
  | 2 -> FileInfo (Demo.decode_pb_cdemo_file_info decoder)
  | 3 -> SyncTick  (* No decoding needed - it's just unit *)
  | 4 -> SendTables (Demo.decode_pb_cdemo_send_tables decoder)
  | 5 -> ClassInfo (Demo.decode_pb_cdemo_class_info decoder)
  | 6 -> StringTables (Demo.decode_pb_cdemo_string_tables decoder)
  | 7 -> Packet (Demo.decode_pb_cdemo_packet decoder)
  | 8 -> SignonPacket (Demo.decode_pb_cdemo_packet decoder)
  | 9 -> ConsoleCmd (Demo.decode_pb_cdemo_console_cmd decoder)
  | 10 -> CustomData (Demo.decode_pb_cdemo_custom_data decoder)
  | 11 -> CustomDataCallbacks (Demo.decode_pb_cdemo_custom_data_callbacks decoder)
  | 12 -> UserCmd (Demo.decode_pb_cdemo_user_cmd decoder)
  | 13 -> FullPacket (Demo.decode_pb_cdemo_full_packet decoder)
  | 14 -> SaveGame (Demo.decode_pb_cdemo_save_game decoder)
  | 15 -> SpawnGroups (Demo.decode_pb_cdemo_spawn_groups decoder)
  | 16 -> AnimationData (Demo.decode_pb_cdemo_animation_data decoder)
  | 17 -> AnimationHeader (Demo.decode_pb_cdemo_animation_header decoder)
  | 18 -> Recovery (Demo.decode_pb_cdemo_recovery decoder)
  | n -> Unknown n