{
  # Ensure this is unique among all clans you want to use.
  meta.name = "ArgoII";
  meta.domain = "argo2.xaver106.de";

  inventory.machines = {
    bunker9 = {
      tags = [ "desktop" ];
    };
    festus = {
      tags = [ "desktop" ];
    };
    terminus = {
      tags = [ "server" ];
    };
  };

  secrets.age.plugins = [
    "age-plugin-yubikey"
  ];

  vars.settings = {
    secretStore = "age";
    recipients.default = [
      # Yubikey post quantum
      "age1tagpq1usmh0025xkk8zkvswk55f65n82mn83vpk4wvk7hqzzr74zxy9yszw3465f89jlj2ugmu0v2ul8d6qprsyyrs4gwuwep5uqe7mh4szvvx3u6eyw9tk7jal7j7a626ax9k5mvne0us5xpzp89rk9n8wu530rwm2qwqgetmcddrpn2c4zexrftz8v58dpa89hyv4yw24pcvxmfv4qk04wftjekdwraql4hxhh76qsy86c6v4j50w2fs52tuf3hdq5lshyywfe57rua50t2pey4eqmdltxyuq694g9y4a2erppzk3925zg2k7scksltn68urgufxspkcgfe5tenvyz384d3mrmxfnpsk76fjl2rkmsdqxj2e8qvxqsdev5tu846dg56h6etvf6wuj3v452z8kzu0s5nv6n8phz699rk8u8x2w4n43pt6x8jgvcz68qyzyjtlng6yvk5refweflz3vcuzje67m4yxhhrpasv8vegg5cexu56fw4ryt29uf6p2nnjl54hdxqskca2mlymm2ttvdgm83wj7eqahp5chwjmxjmnhqpztntq7pjgns5uu84e649wx9nklw6kuhxdygfpeefnc3l9zcre2zkmu6k3vyyjkpzcc3ul4nwcszmwgux6dfqxtqsurkxm43nqrvwf65vaf8pt4uyff7z2yp994e0nfj6ttvggfkvg4qcmkjp2dng32kcwavw46z7s6wz0pkshqy4swq3tstvmkfunjxa53cfe2yxv0j4ghl4n9sdtmj83cyqg5dyc7yqm6s4pw5lek0u8fy5vq5xrx33e7es33tcnqry8qq7wmk9mxe38t8z244dr6juw6gadxsy7mpnzmk8y44uqrxt2tfzy8sz8thpsc3h9f9kp3l2jvty8cvyvhqvhyp72wsj593yqcrrkhhwfalzjnefpee54vmdgrdfeuq2k65fuszp4mg0tpye5y4cvpddj8y540yqdnr9cqpy7qnys0cxws9p5f9xnkhxrnt5wnftv7v7pqkxp4w73qcqt3p3g98nkej5ur0r8tvy239a523vj5ck0e29gq6ywz362jh05g6ll8g7l2qtfz43mllura7e6vl3934mtyq3euu66yeugp64rxqjhjg9pme29q7jc75uds2l68dt4kqznd9jw7adhfqdvtf4rqdgug99udt878jz5pezk843ate5zj006egkpuqc0jerzje4fn56q9egc2f8zznzt26uem9unuxpam8ps5ftmyvzhcystv7gaukujs08f0ztrruduufm9smqe9ys8mc5n3zy4ug0yvnz3cj9qsv9amy7zqp8mshxu5z9e04yyhm0239wpq23q36w80l9ptahdklhqgq8v622exgpe0h6ehf2gt8mwrgr98j96sk9ztvz348kem6al822whn93qww8j93p8zm3vkyxqdtlyx4nfkadkd94zfrt3q97mf444cqyhcxxaca47gsgkpdaqhzqnp8jczy2v4grvjqqenq6405khqszuf308tf3th893m7vjfqmk57e0t38p86wdznvmdajs4w87s58ned0200ppj8627dje578wfnej7gy0g2u4h36edu7k2myqxr3rs88j7yf80mdzsa46dy43w5p5jxa4cfjdgdt3rsy4s9nnchlcuq6f55xq4aft4u05spl2ez33vf2ttuqw0sgn2mzqx9xev277y9exyggus5q2ze5q0dwp2f4v5w9y8f3feyqt5pd95hwq95qxxva3y3vgr0ptxqpd49nrw9ceszsau7zp5dkx6wtpcj920dztaz6v63d3vkm8f53ukgc25hacfqrntmrtl5uhwa9mhgzgvde72lz825aqmxrkt429j5aryxvyhxqmrxcyjczehlvfu7tmkmyfzg76pnfugpk834f2gtzyvnzmuwpwnsuf0r3r42jern2uk6w3sca59nnm0heqa24247wexk2czrmuh3rd06gvexgfp5a4q"
      # Backup post quantum
      "age1tagpq1f6my7rx5du3ckur3y2j2kz3chuyqddzsyn9akvjxty3sptzseu45p8zvz3epjc7zzvmwlpaafzakx3ye8c409snznxuhf543c8q985hpz4zssf4sxya6sg2cjmzmm6yzep4e5tvzg52zzgdhsf7zzak4fp5w5es9g9xuxc92kgxtedqxhc855z8q3y44eqc2errk7h9zt9f2hvuf0z45k9qj62t8ztpc38h09xkz7vazqyv5j5y4yzrrkjskh9fr5lysjp78r0f9estzjt2mfw8u7vk774fyhl382td4jheh229tax22qpsr9le6zd0mh5eeqsf0ghpnglzx37zqtxa8930zq6l67c744eannsf4e0rkvuf45gurqrzfcz6t5x4833phx778zaujz33vfem8xjkxvruscea40tffenyc7zjcw3ry8k5r955uxk7xxvae0tzknr5s30t6zvg3f0chfqu222ven7yyxv0k3hpjvcxmpv8ve7jp7uuqrrcsyer0kemq0dsjknyqs8rykyq39zups9dej0qt2v3a5rtfkwdz5t3fexcnggl64mrlqzth9xhpqyspy5ngpsf59e60vdduy263hcz9qm6uhdcsy3z65ue3vkqjj9anhg4llzu5pss89dt2x0rmysv2gqqhx7dulgasfv2sc78g26cn54ev5zhspkt0szjscrq3srntgesjtfsvhzqjrgcvd7fjqrak4v7xg3tht24pvnvvrm8u5rgyej8fasd9ej2lfxq2uldvnxyszhcdydf87saht4xrsnhzynyj5fr8xg5nlutjj4qnmn5kjkmw88es2493r8yzwlszr9hr84w7jjmehjemhpnk4zkxjx9z3egar3dq7fk2pgnvt5ynkexcetthnrmw7gkat99dtsnh8c2gyx5x2rk0l264h52wyl2t2uqrja5jcvtenwyvhasfzfmhh0qqtwnhersu5tx8sauhcfkgknrkhjdu3dcd7y2zpjflesrmqp8ygrycw2f6u4m0m6k83jqn6re5vfvm3q6y22aydsngcfpqjk8yksdc57tqcyutj6wy3d446nefqamlqyx6f2w2e4nhzu9t86t8sllusrujup3vsxzx9lvum0d6dvfjz6u5593dawg9u0wgxgckfm3qj8r8uzcr8jvd2mnyz944fqqcrrqr56r9jx5thuzj4yc2hywj5lz7csn89unyxszfwqhgqn858rmywa89r9dmdpeqdpz6rcvtxgrauutkued6haexa0gvr3yrx9008zgeg6z66wrhhxa6dshv29p3q7xeaq437kkftaezjfhv0t3djarfusxzax4nnkt4zuhhej33pnpsy7xtyvasku2fj5e64zrhys4rk9pcll6jldzetwggqqs6uqpjsl9qhydgj8dtg2qqgqvmty72dctkmcf8rukzspxcq40u4s045vaq8w3pn3059hn3s08wrf4x9j9vkauf5pg8fgkrklcrmjtpt7zg9yugx7h4yf96p9c6xg663psu7ezuwgu6fprvg9klqe78uvz9u2d8cu3v9mxlkqg8pqekcm943ruqjw56k7cs4wm802sf749nzvfvz4sft37skzlm8dnzzap0gextk6vqdyh5k82wx5028sjtunutev05hy60eyknpzrc662a3zfjd5ssqf7qhrkn424u289ch7uvec969hrfd3wpef3dydc866yjls8rnz09q9p4l9d3rjr6fg7ftuscpmg7jrcjnq7g0ctg9fsvutsu0jtupnldv6cr7ymsduusz6nvd8xx3nru5s6p3p2uyt7ykyepjrdyjpfq6u54ncruvla9t49we2gslt4cr0fw5xkn6e7jeq8x95mv94x99du43wcyz2ds9rhr3ffpv3qmdhefmnh4ee5ht46hrxz0zv5hs6kernpu5v0xy6xylezazpp2n5t42vhtkpxzgettk8mve6k0rn00pz5vkn4glyq3zx0x8"
    ];
  };

  

  # Docs: See https://docs.clan.lol/latest/services/definition/
  inventory.instances = {

    internet = {
      roles.default.machines."bunker9".settings.host = "192.168.10.20";
      roles.default.machines."festus".settings.host = "192.168.10.21";
      roles.default.machines."terminus".settings.host = "terminus.argo2.xaver106.de";
    };

    importer = {
      module.name = "importer";
      roles.default.tags = [ "all" ];
      roles.default.extraModules = [
        ./common/nixos
        ./modules
      ];
    };

    # Docs: https://docs.clan.lol/latest/services/official/sshd/
    # SSH service for secure remote access to machines.
    # Generates persistent host keys and configures authorized keys.
    sshd = {
      roles.server.tags = [ "all" ];
      roles.client.tags = [ "all" ];
      roles.server.settings.authorizedKeys = {
        # Insert the public key that you want to use for SSH access.
        # All keys will have ssh access to all machines ("tags.all" means 'all machines').
        # Alternatively set 'users.users.root.openssh.authorizedKeys.keys' in each machine
        "1Password" = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBlG2On4t+CXVgkvgdTsMkDLH/tCDLUL7QtnFJGwkCnP";
        "Yubikey" = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIMtwoZrnYD5TiN9WJPPDU6OiyzCX5EIPp7042a1QK+FWAAAABHNzaDo=";
        "YubiKey-Backup" = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIMbfHcZ1InSOIUxdkIRNCCdqf+hZ5XA8yJtZFHauFJsiAAAABHNzaDo=";
      };
    };

    # Docs: https://docs.clan.lol/latest/services/official/users/
    # Root password management for all machines.
    user-root = {
      module = {
        name = "users";
      };
      roles.default.tags = [ "all" ];
      roles.default.settings = {
        user = "root";
        prompt = true;
        share = true;
      };
      roles.default.extraModules = [ ./users/root ];
    };

    user-xaver106 = {
      module = {
        name = "users";
      };
      roles.default.tags = [ "desktop" ];
      roles.default.settings = {
        user = "xaver106";
        prompt = true;
        share = true;
      };
      roles.default.extraModules = [ ./users/xaver106 ];
    };

    # Docs: https://docs.clan.lol/latest/services/official/tor/
    # Tor network provides secure, anonymous connections to your machines
    # All machines will be accessible via Tor as a fallback connection method
    tor = {
      roles.server.tags.nixos = { };
    };
  };

  # Additional NixOS configuration can be added here.
  # machines/server/configuration.nix will be automatically imported.
  # See: https://docs.clan.lol/latest/guides/inventory/autoincludes/
  machines = {
    # server = { config, ... }: {
    #   environment.systemPackages = [ pkgs.asciinema ];
    # };
  };
}
