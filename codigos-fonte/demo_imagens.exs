NxPy.init_python(extra_deps: ["scikit-image==0.25.2"])

# Tensor {:u, 8} com forma {320, 480, 3}
imagem = Demo.imagem_sintetica()

{resultado, _globals} =
  Pythonx.eval(
    """
    import numpy as np
    from skimage import color, filters, util
    from nx_py import NxTensor

    arr = img.array   # a imagem vista como ndarray
    bordas = filters.sobel(color.rgb2gray(arr))
    saida = np.stack([bordas / bordas.max()] * 3, axis=-1)

    NxTensor(util.img_as_ubyte(np.clip(saida, 0, 1)))
    """,
    %{"img" => imagem}
  )

# Tipo e forma são lidos do objeto devolvido pelo Python
processada = NxPy.from_python(resultado)
#=> #Nx.Tensor<u8[320][480][3]>
