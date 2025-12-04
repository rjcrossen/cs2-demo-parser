open Parser
open Snappy

(* CS2 Demo File Format:
   Bytes 0-7:   "PBDEMS2\0" signature
   Bytes 8-11:  File length (int32 LE)
   Bytes 12-15: Unknown metadata (int32 LE)
   Byte 16+:    Demo commands: [cmd: varint][tick: varint][size: varint][data]
                where cmd = command_type | (is_compressed ? 64 : 0)
*)

let header_size = 16

let () =
  (* Read demo file *)
  let ic = open_in_bin "demos/dust2_demo.dem" in
  let content = really_input_string ic (in_channel_length ic) in
  close_in ic;

  (* Verify signature *)
  let signature = String.sub content 0 8 in
  if signature <> "PBDEMS2\000" then
    failwith "Invalid demo file signature";
  
  Printf.printf "Demo file: %s\n" "demos/dust2_demo.dem";
  Printf.printf "File size: %d bytes\n" (String.length content);
  
  (*
  (* Parse first command (should be DEM_FileHeader) *)
  let (cmd_raw, ptr1) = read_varint_from_string content header_size in
  let (tick, ptr2) = read_varint_from_string content ptr1 in
  let (size, ptr3) = read_varint_from_string content ptr2 in
  
  let cmd_type = cmd_raw land (lnot 64) in
  let is_compressed = (cmd_raw land 64) <> 0 in
  
  Printf.printf "\nFirst command:\n";
  Printf.printf "  Type: %d (DEM_FileHeader)\n" cmd_type;
  Printf.printf "  Tick: %d\n" tick;
  Printf.printf "  Compressed: %b\n" is_compressed;
  Printf.printf "  Size: %d bytes\n" size;
  Printf.printf "  Message starts at byte: %d\n" ptr3;
  
  (* Extract the message bytes *)
  let message_bytes = String.sub content ptr3 size in
  let message_decoder = Decoder.of_bytes (Bytes.of_string message_bytes) in
  
  (* Decode the header *)
  if cmd_type = 1 then begin
    let header = decode_pb_cdemo_file_header message_decoder in
    Printf.printf "\nDemo Header:\n";
    Printf.printf "  Stamp: %s\n" header.demo_file_stamp;
    (match header.server_name with
     | Some name -> Printf.printf "  Server: %s\n" name
     | None -> ());
    (match header.map_name with
     | Some map -> Printf.printf "  Map: %s\n" map
     | None -> ());
    (match header.game_directory with
     | Some dir -> Printf.printf "  Game: %s\n" dir
     | None -> ())
  end else
    Printf.printf "Warning: Expected DEM_FileHeader (1), got %d\n" cmd_type
    *)

  (* Parse all commands *)

  let compressed_count = ref 0 in
  let command_count = ref 0 in

  let rec parse_command pos =
    let (cmd_raw, ptr1) = read_varint_from_string content pos in
    let (tick, ptr2) = read_varint_from_string content ptr1 in
    let (size, ptr3) = read_varint_from_string content ptr2 in

    let cmd_type = cmd_raw land (lnot 64) in
    let is_compressed = (cmd_raw land 64) <> 0 in

    Printf.printf "\nCommand at byte %d:\n" pos;
    Printf.printf "  Type: %d\n" cmd_type;
    Printf.printf "  Tick: %d\n" tick;
    Printf.printf "  Compressed: %b\n" is_compressed;
    Printf.printf "  Size: %d bytes\n" size;

    incr command_count;
    if is_compressed then incr compressed_count;

    match cmd_type with
    | 0 -> 
      Printf.printf "Reached DEM_Stop after %d commands\n" !command_count;
      Printf.printf "Compressed messages: %d\n" !compressed_count;
    | _ ->
      let message_string = String.sub content ptr3 size in
      let decompressed_string = 
        if is_compressed then
          let message_bytes = Bytes.of_string message_string in
          let decompressed_bytes = uncompress message_bytes in
          Printf.printf "  Decompressed: %d -> %d bytes\n" size (Bytes.length decompressed_bytes);
          String.of_bytes decompressed_bytes
        else
          message_string
      in
      if String.length decompressed_string > 0 then begin
        let _message = decode_command cmd_type (Bytes.of_string decompressed_string) in
        ()
      end;
      parse_command (ptr3 + size)
  in
  parse_command header_size