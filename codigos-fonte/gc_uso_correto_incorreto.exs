# Incorreto: `original` deixa de ser referenciado antes do uso de `reconstruido`.
# O coletor de lixo pode liberar o DeviceBuffer, e `reconstruido` passa a ler
# memória já liberada.
def incorreto(original) do
  {obj, _} = Pythonx.eval("arr = tensor.array; arr *= 10; tensor", %{"tensor" => original})
  reconstruido = NxPy.from_python(obj, backend: EXLA.Backend)
  consumir(reconstruido)
end

# Correto: `original` é devolvido junto com o resultado e permanece alcançável
# até depois do último uso de `reconstruido`.
def correto(original) do
  {obj, _} = Pythonx.eval("arr = tensor.array; arr *= 10; tensor", %{"tensor" => original})
  reconstruido = NxPy.from_python(obj, backend: EXLA.Backend)
  resultado = consumir(reconstruido)
  {resultado, original}
end
