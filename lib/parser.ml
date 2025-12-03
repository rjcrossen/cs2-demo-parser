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