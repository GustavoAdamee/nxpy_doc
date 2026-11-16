# Prepara o ambiente Python: numpy, ml_dtypes e o pacote nx_py
NxPy.init_python()

tensor = Nx.iota({5}, type: {:s, 32}, backend: {EXLA.Backend, client: :host})

# O tensor é passado diretamente como variável global do código Python
{result, _globals} =
  Pythonx.eval(
    """
    arr = tensor.array   # tensor é um nx_py.NxTensor; arr é um ndarray
    arr *= 10            # escrita in-place no DeviceBuffer do EXLA
    tensor
    """,
    %{"tensor" => tensor}
  )

# Reconstrução: forma e tipo são lidos do próprio objeto Python
updated = NxPy.from_python(result, backend: EXLA.Backend)
values = Nx.to_flat_list(updated)
#=> [0, 10, 20, 30, 40]

# O tensor original continua referenciado após o último uso de `updated`
{values, tensor}
