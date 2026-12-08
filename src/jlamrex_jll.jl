# Use baremodule to shave off a few KB from the serialized `.ji` file
baremodule jlamrex_jll
using Base
using Base: UUID
using LazyArtifacts
using MPIPreferences
Base.include(@__MODULE__, joinpath("..", ".pkg", "platform_augmentation.jl"))
import JLLWrappers

JLLWrappers.@generate_main_file_header("jlamrex")
JLLWrappers.@generate_main_file("jlamrex", Base.UUID("c2f859ea-7391-50f4-8a34-fe6545bb8215"))
end  # module jlamrex_jll
