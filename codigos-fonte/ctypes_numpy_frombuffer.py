import ctypes
import numpy as np

# address, data_size, dtype_str e shape: obtidos de Nx.to_pointer/2 no Elixir
buf = (ctypes.c_uint8 * data_size).from_address(address)
arr = np.frombuffer(buf, dtype=np.dtype(dtype_str)).reshape(shape)
