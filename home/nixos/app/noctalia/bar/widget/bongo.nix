{ ... }: {
  programs.noctalia = {
    settings = {
      widget.bongo = {
        type = "noctalia/bongocat:cat";

        input_devices = [
          "/dev/input/by-path/*-event-kbd"
          "/dev/input/by-path/*-event-mouse"
        ];

        audio_spectrum = true;
      };
    };
  };
}
