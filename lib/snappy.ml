open Ctypes
open Foreign

let lib = Dl.dlopen ~filename:"/opt/homebrew/lib/libsnappy.dylib" ~flags:[Dl.RTLD_NOW]

let snappy_uncompressed_length = foreign ~from:lib "snappy_uncompressed_length"
  (ptr char @-> size_t @-> ptr size_t @-> returning int)

let snappy_uncompress = foreign ~from:lib "snappy_uncompress" 
  (ptr char @-> size_t @-> ptr char @-> ptr size_t @-> returning int)


(* Foreign function interface to snappy header *)
let uncompress (input : bytes) : bytes =
  let input_len = Unsigned.Size_t.of_int (Bytes.length input) in
  let input_arr = CArray.of_string (Bytes.to_string input) in

  let output_len_ptr = allocate size_t (Unsigned.Size_t.of_int 0) in
  let length_result = snappy_uncompressed_length
    (CArray.start input_arr)
    input_len
    output_len_ptr in
  
  if length_result <> 0 then
    failwith "Snappy: failed to get uncompressed length";

  let output_len = Unsigned.Size_t.to_int !@output_len_ptr in
  let output_arr = CArray.make char output_len in
  
  let result = snappy_uncompress
    (CArray.start input_arr)
    input_len
    (CArray.start output_arr)
    output_len_ptr in

  if result = 0 then
    let output_str = string_from_ptr (CArray.start output_arr) ~length:output_len in
    Bytes.of_string output_str 
  else
    failwith "Snappy decompression failed"

