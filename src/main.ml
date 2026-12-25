open Containers
open Nocrypto.Hash

let hash_blob bs =
  let header = "blob " ^ string_of_int (Bytes.length bs) ^ "\000" in
  let blob = Bytes.cat (String.to_bytes header) bs in
  Cstruct.of_bytes blob |> SHA1.digest |> Hex.of_cstruct |> Hex.show


let () =
  let bytes =
    let buf = Buffer.create 4096 in
    let chunk = Bytes.create 4096 in
    let rec loop () =
      let n = input stdin chunk 0 4096 in
      if n > 0 then (
        Buffer.add_subbytes buf chunk 0 n;
        loop ()
      )
    in
    loop ();
    Buffer.to_bytes buf
  in
  let hash = hash_blob bytes in
  output_string stdout hash
