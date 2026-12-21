GitHub action to fetch and extract Steinberg's ASIO SDK
=======================================================

This GitHub action downloads [Steinberg's ASIO SDK](https://www.steinberg.net/developers/asiosdk-open/)
and extracts it to a target directory.


## Usage

~~~yaml
name: "Fetch ASIO SDK example"

on:
  push:

jobs:
  build:
    runs-on: windows-latest

  steps:
    - name: Checkout repository
      uses: actions/checkout@v6

    - name: Download and extract ASIO
      uses: umlaeute/download-asiosdk@v1
      with:
        output-directory: '3rdparty/ASIOSDK
        version: 'latest'
~~~

## Inputs

| Input | Description | Required | Default |
|-------|-------------|----------|---------|
| `output-directory` | where to put the SDK files | yes | `ASIOSDK` |
| `version` | which version of the SDK to fetch | yes | `latest` |

The `output-directory` directly contains the SDK files (e.g. `<output-directory>/common/asio.h`)

`version` might be a specific version (e.g. `2.3.4`) or `latest` (the current version as published by Steinberg).
As of today (2026-12-21) the following versions are supported:
- `2.3.4`
- `latest` (currently: *2.3.5*)
- `2.3.5` (currently an alias for `latest`)

Specifying an unsupported version will make the action fail.


## Outputs

| Output | Description |
|--------|-------------|
| `include-directory`  | the base directory for the ASIO SDK files |

this is the same as the `output-directory` *input*.


## Legal

© 2026, IOhannes m zmölnig <zmoelnig@iem.at>, Institute of Electronic Music and Acoustics, Graz

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are
met:

1. Redistributions of source code must retain the above copyright notice,
   this list of conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright
   notice, this list of conditions and the following disclaimer in the
   documentation and/or other materials provided with the distribution.
3. Neither the name of the copyright holder nor the names of its
   contributors may be used to endorse or promote products derived from this
   software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
