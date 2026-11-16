defimpl Pythonx.Encoder, for: Nx.Tensor do
  def encode(tensor, _encoder) do
    backend = tensor.data.__struct__

    cond do
      backend == Nx.BinaryBackend ->
        NxPy.Encoder.encode_binary(tensor)    # caminho com cópia

      function_exported?(backend, :to_pointer, 2) ->
        NxPy.Encoder.encode_pointer(tensor)   # caminho sem cópia

      true ->
        raise Protocol.UndefinedError,
          protocol: @protocol,
          value: tensor,
          description: "nx_py does not support ..."
    end
  end
end
