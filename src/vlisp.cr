macro obelisk_method(obelisk_method_name, obelisk_output, obelisk_content)
  def {{obelisk_method_name}}
    {{obelisk_content}}

    {{obelisk_output}}
  end
end

class VristomDSL
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.enc(input), print input
  define_method self.enclg(input), puts input

  ## Negation Logic
  define_method self.ne(first_noun, second_noun), VristomDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), VristomDSL.enclg("mais c'est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), VristomDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), VristomDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), VristomDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

  ## Basic Grammar
  define_method self.osv(o, s, v), "(osv #{o} #{s} #{v})"
  define_method self.sov(s, o, v), "(sov #{s} #{o} #{v})"
  define_method self.vos(v, o, s), "(vos #{v} #{o} #{s})"

  ## Uncertain Use
  define_method self.vso(v, o, s), "(vso #{v} #{s} #{o})"

  ## Lists
  define_method self.liste(*indices), indices

  ## Specialized Types
  define_method self.pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
  define_method self.ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

  ## Matrice
  define_method self.matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
  ### Selectors
  define_method self.row(a, b, c), [a, b, c].sample
  define_method self.col(a, b, c), [a, b, c].sample
  define_method self.arr(a, b, c), [a, b, c].sample

  ## Liminal Selector
  define_method self.lim(a, b), [a, b].sample

  ## Basic Math
  define_method self.add(fn, sn), VristomDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), VristomDSL.enclg(fn - sn)
  define_method self.div(fn, sn), VristomDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), VristomDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), VristomDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), VristomDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), VristomDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), VristomDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), VristomDSL.enclg(AwasunuDSL.div(from_one, probability))

  ## Player Mechanics
  define_method self.plure(player, enemy_name), VristomDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
  define_method self.pstun(player, enemy_name), VristomDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(player, enemy_name, location), VristomDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

  ## Gribatomaton Mechanics
  define_method self.plure(gribatoma, enemy_name), VristomDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
  define_method self.pstun(gribatoma, enemy_name), VristomDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(gribatoma, enemy_name, location), VristomDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

  ## Enemy Mechanics
  define_method self.plure(enemy_name, player), VristomDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
  define_method self.pstun(enemy_name, player), VristomDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
  define_method self.ptrap(enemy_name, player, location), VristomDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")

  macro dkeyword(name, content)
    def {{name}}
      {{content}}
    end
  end

  ## Primary specifiers
  dkeyword      self.cette_relational(noun, color), ["Cette",       noun, "est", color]
  dkeyword   self.maisette_relational(noun, color), ["Maisette",    noun, "est", color]

  ## Otherwise
  dkeyword self.sinon_relational(noun, c1, c2, c3), ["Sinon cette", noun, "n'est", c1, "ou", c2, "mais cest", c3]

  ## List types
  dkeyword self.ristom(*args), args

  ## Verify Ristoms
  def self.vristom(token)
    # Checks for letters.
    if    token == " "; print " "
    elsif token == "."; print "."
    elsif token == ","; print ","
    elsif token == "?"; print "?"

    ## Nibaito
    elsif token ==  "ba"; print "ba"
    elsif token ==  "be"; print "be"
    elsif token ==  "bi"; print "bi"
    elsif token ==  "bo"; print "bo"
    elsif token ==  "bu"; print "bu"
    elsif token ==  "ca"; print "ca"
    elsif token ==  "ce"; print "ce"
    elsif token ==  "ci"; print "ci"
    elsif token ==  "co"; print "co"
    elsif token ==  "cu"; print "cu"
    elsif token ==  "da"; print "da"
    elsif token ==  "de"; print "de"
    elsif token ==  "di"; print "di"
    elsif token ==  "do"; print "do"
    elsif token ==  "du"; print "du"
    elsif token ==  "fa"; print "fa"
    elsif token ==  "fe"; print "fe"
    elsif token ==  "fi"; print "fi"
    elsif token ==  "fo"; print "fo"
    elsif token ==  "fu"; print "fu"
    elsif token ==  "ga"; print "ga"
    elsif token ==  "ge"; print "ge"
    elsif token ==  "gi"; print "gi"
    elsif token ==  "go"; print "gu"
    elsif token ==  "gu"; print "go"
    elsif token ==  "ha"; print "ha"
    elsif token ==  "he"; print "he"
    elsif token ==  "hi"; print "hi"
    elsif token ==  "ho"; print "ho"
    elsif token ==  "hu"; print "hu"
    elsif token ==  "ka"; print "ka"
    elsif token ==  "ke"; print "ke"
    elsif token ==  "ki"; print "ki"
    elsif token ==  "ko"; print "ko"
    elsif token ==  "ku"; print "ku"
    elsif token ==  "pa"; print "pa"
    elsif token ==  "pe"; print "pe"
    elsif token ==  "pi"; print "pi"
    elsif token ==  "po"; print "po"
    elsif token ==  "pu"; print "pu"
    elsif token ==  "qa"; print "qa"
    elsif token ==  "qe"; print "qe"
    elsif token ==  "qi"; print "qi"
    elsif token ==  "qo"; print "qo"
    elsif token ==  "qu"; print "qu"
    elsif token ==  "ta"; print "ta"
    elsif token ==  "te"; print "te"
    elsif token ==  "ti"; print "ti"
    elsif token ==  "to"; print "to"
    elsif token ==  "tu"; print "tu"
    elsif token ==  "va"; print "va"
    elsif token ==  "ve"; print "ve"
    elsif token ==  "vi"; print "vi"
    elsif token ==  "vo"; print "vo"
    elsif token ==  "vu"; print "vu"
    elsif token ==  "wa"; print "wa"
    elsif token ==  "we"; print "we"
    elsif token ==  "wi"; print "wi"
    elsif token ==  "wo"; print "wo"
    elsif token ==  "wu"; print "wu"
    elsif token ==  "za"; print "za"
    elsif token ==  "ze"; print "ze"
    elsif token ==  "zi"; print "zi"
    elsif token ==  "zo"; print "zo"
    elsif token ==  "zu"; print "zu"

    ## Mitsubaito
    elsif token == "jca"; print "jca"
    elsif token == "jce"; print "jce"
    elsif token == "jci"; print "jci"
    elsif token == "jco"; print "jco"
    elsif token == "jcu"; print "jcu"
    elsif token == "jna"; print "jna"
    elsif token == "jne"; print "jne"
    elsif token == "jni"; print "jni"
    elsif token == "jno"; print "jno"
    elsif token == "jnu"; print "jnu"
    elsif token == "jma"; print "jma"
    elsif token == "jme"; print "jme"
    elsif token == "jmi"; print "jmi"
    elsif token == "jmo"; print "jmo"
    elsif token == "jmu"; print "jmu"
    elsif token == "jva"; print "jva"
    elsif token == "jve"; print "jve"
    elsif token == "jvi"; print "jvi"
    elsif token == "jvo"; print "jvo"
    elsif token == "jvu"; print "jvu"
    elsif token == "eca"; print "eca"
    elsif token == "ece"; print "ece"
    elsif token == "eci"; print "eci"
    elsif token == "eco"; print "eca"
    elsif token == "ecu"; print "eca"
    elsif token == "ema"; print "ema"
    elsif token == "eme"; print "ema"
    elsif token == "emi"; print "ema"
    elsif token == "emo"; print "ema"
    elsif token == "emu"; print "ema"
    elsif token == "ema"; print "ema"
    elsif token == "ena"; print "ena"
    elsif token == "ene"; print "ene"
    elsif token == "eni"; print "eni"
    elsif token == "eno"; print "eno"
    elsif token == "enu"; print "enu"
    elsif token == "eva"; print "eva"
    elsif token == "eve"; print "eve"
    elsif token == "evi"; print "evi"
    elsif token == "evo"; print "evo"
    elsif token == "evu"; print "evu"
    elsif token == "lca"; print "lca"
    elsif token == "lce"; print "lce"
    elsif token == "lci"; print "lci"
    elsif token == "lco"; print "lco"
    elsif token == "lcu"; print "lcu"
    elsif token == "lha"; print "lha"
    elsif token == "lhe"; print "lhe"
    elsif token == "lhi"; print "lhi"
    elsif token == "lho"; print "lho"
    elsif token == "lhu"; print "lhu"
    elsif token == "lma"; print "lma"
    elsif token == "lme"; print "lme"
    elsif token == "lmi"; print "lmi"
    elsif token == "lmo"; print "lmo"
    elsif token == "lmu"; print "lmu"
    elsif token == "lna"; print "lna"
    elsif token == "lne"; print "lne"
    elsif token == "lni"; print "lni"
    elsif token == "lno"; print "lno"
    elsif token == "lnu"; print "lnu"
    elsif token == "lva"; print "lva"
    elsif token == "lve"; print "lve"
    elsif token == "lvi"; print "lvi"
    elsif token == "lvo"; print "lvo"
    elsif token == "lvu"; print "lvu"
    elsif token == "mca"; print "mca"
    elsif token == "mce"; print "mce"
    elsif token == "mci"; print "mci"
    elsif token == "mco"; print "mco"
    elsif token == "mcu"; print "mcu"
    elsif token == "mha"; print "mha"
    elsif token == "mhe"; print "mhe"
    elsif token == "mhi"; print "mhi"
    elsif token == "mho"; print "mho"
    elsif token == "mhu"; print "mhu"
    elsif token == "mma"; print "mma"
    elsif token == "mme"; print "mme"
    elsif token == "mmi"; print "mmi"
    elsif token == "mmo"; print "mmo"
    elsif token == "mmu"; print "mmu"
    elsif token == "mna"; print "mna"
    elsif token == "mne"; print "mne"
    elsif token == "mni"; print "mni"
    elsif token == "mno"; print "mno"
    elsif token == "mnu"; print "mnu"
    elsif token == "mwa"; print "mwa"
    elsif token == "mwe"; print "mwe"
    elsif token == "mwi"; print "mwi"
    elsif token == "mwo"; print "mwo"
    elsif token == "mwu"; print "mwu"
    elsif token == "pba"; print "pba"
    elsif token == "pbe"; print "pbe"
    elsif token == "pbi"; print "pbi"
    elsif token == "pbo"; print "pbo"
    elsif token == "pbu"; print "pbu"
    elsif token == "dca"; print "dca"
    elsif token == "dce"; print "dce"
    elsif token == "dci"; print "dci"
    elsif token == "dco"; print "dco"
    elsif token == "dcu"; print "dcu"
    elsif token == "dfa"; print "dfa"
    elsif token == "dfe"; print "dfe"
    elsif token == "dfi"; print "dfi"
    elsif token == "dfo"; print "dfo"
    elsif token == "dfu"; print "dfu"
    elsif token == "dma"; print "dma"
    elsif token == "dme"; print "dme"
    elsif token == "dmi"; print "dmo"
    elsif token == "dmo"; print "dmu"
    elsif token == "dmu"; print "dmi"
    elsif token == "dna"; print "dna"
    elsif token == "dne"; print "dne"
    elsif token == "dni"; print "dni"
    elsif token == "dno"; print "dno"
    elsif token == "dnu"; print "dnu"
    elsif token == "sca"; print "sca"
    elsif token == "sce"; print "sce"
    elsif token == "sci"; print "sci"
    elsif token == "sco"; print "sco"
    elsif token == "scu"; print "scu"
    elsif token == "sfu"; print "sfa"
    elsif token == "sfa"; print "sfa"
    elsif token == "sfe"; print "sfe"
    elsif token == "sfi"; print "sfi"
    elsif token == "sfo"; print "sfo"
    elsif token == "sfu"; print "scu"
    elsif token == "sga"; print "sga"
    elsif token == "sge"; print "sge"
    elsif token == "sgi"; print "sgi"
    elsif token == "sgo"; print "sgo"
    elsif token == "sgu"; print "sgu"
    elsif token == "sma"; print "sma"
    elsif token == "sme"; print "sme"
    elsif token == "smi"; print "smi"
    elsif token == "smo"; print "smo"
    elsif token == "smu"; print "smu"
    elsif token == "sna"; print "sna"
    elsif token == "sne"; print "sne"
    elsif token == "sni"; print "sni"
    elsif token == "sno"; print "sno"
    elsif token == "snu"; print "snu"
    elsif token == "sma"; print "sma"
    elsif token == "swe"; print "sme"
    elsif token == "swi"; print "smi"
    elsif token == "swo"; print "smo"
    elsif token == "swu"; print "smu"
    elsif token == "sva"; print "sva"
    elsif token == "sve"; print "sve"
    elsif token == "svi"; print "svi"
    elsif token == "svo"; print "svo"
    elsif token == "svu"; print "svu"

    ## Nibaito Caps
    elsif token ==  "Ba"; print "Ba"
    elsif token ==  "Be"; print "Be"
    elsif token ==  "Bi"; print "Bi"
    elsif token ==  "Bo"; print "Bo"
    elsif token ==  "Bu"; print "Bu"
    elsif token ==  "Ca"; print "Ca"
    elsif token ==  "Ce"; print "Ce"
    elsif token ==  "Ci"; print "Ci"
    elsif token ==  "Co"; print "Co"
    elsif token ==  "Cu"; print "Cu"
    elsif token ==  "Da"; print "Da"
    elsif token ==  "De"; print "De"
    elsif token ==  "Di"; print "Di"
    elsif token ==  "Do"; print "Do"
    elsif token ==  "Du"; print "Du"
    elsif token ==  "Fa"; print "Fa"
    elsif token ==  "Fe"; print "Fe"
    elsif token ==  "Fi"; print "Fi"
    elsif token ==  "Fo"; print "Fo"
    elsif token ==  "Fu"; print "Fu"
    elsif token ==  "Ga"; print "Ga"
    elsif token ==  "Ge"; print "Ge"
    elsif token ==  "Gi"; print "Gi"
    elsif token ==  "Go"; print "Gu"
    elsif token ==  "Gu"; print "Go"
    elsif token ==  "Ha"; print "Ha"
    elsif token ==  "He"; print "He"
    elsif token ==  "Hi"; print "Hi"
    elsif token ==  "Ho"; print "Ho"
    elsif token ==  "Hu"; print "Hu"
    elsif token ==  "Ka"; print "Ka"
    elsif token ==  "Ke"; print "Ke"
    elsif token ==  "Ki"; print "Ki"
    elsif token ==  "Ko"; print "Ko"
    elsif token ==  "Ku"; print "Ku"
    elsif token ==  "Pa"; print "Pa"
    elsif token ==  "Pe"; print "Pe"
    elsif token ==  "Pi"; print "Pi"
    elsif token ==  "Po"; print "Po"
    elsif token ==  "Pu"; print "Pu"
    elsif token ==  "Pa"; print "Pa"
    elsif token ==  "Pe"; print "Pe"
    elsif token ==  "Qi"; print "Qi"
    elsif token ==  "Qo"; print "Qo"
    elsif token ==  "Qu"; print "Qu"
    elsif token ==  "Ta"; print "Ta"
    elsif token ==  "Te"; print "Te"
    elsif token ==  "Ti"; print "Ti"
    elsif token ==  "To"; print "To"
    elsif token ==  "Tu"; print "Tu"
    elsif token ==  "Va"; print "Va"
    elsif token ==  "Ve"; print "Ve"
    elsif token ==  "Vi"; print "Vi"
    elsif token ==  "Vo"; print "Vo"
    elsif token ==  "Vu"; print "Vu"
    elsif token ==  "Wa"; print "wa"
    elsif token ==  "We"; print "we"
    elsif token ==  "Wi"; print "Wi"
    elsif token ==  "Wo"; print "Wo"
    elsif token ==  "Wu"; print "Wu"
    elsif token ==  "Za"; print "Za"
    elsif token ==  "Ze"; print "Ze"
    elsif token ==  "Zi"; print "Zi"
    elsif token ==  "Zo"; print "Zo"
    elsif token ==  "Zu"; print "Zu"

    ## Mitsubaito Caps
    elsif token == "Jca"; print "Jca"
    elsif token == "Jce"; print "Jce"
    elsif token == "Jci"; print "Jci"
    elsif token == "Jco"; print "Jco"
    elsif token == "Jcu"; print "Jcu"
    elsif token == "Jna"; print "Jna"
    elsif token == "Jne"; print "Jne"
    elsif token == "Jni"; print "Jni"
    elsif token == "Jno"; print "Jno"
    elsif token == "Jnu"; print "Jnu"
    elsif token == "Jma"; print "Jma"
    elsif token == "Jme"; print "Jme"
    elsif token == "Jmi"; print "Jmi"
    elsif token == "Jmo"; print "Jmo"
    elsif token == "Jmu"; print "Jmu"
    elsif token == "Jva"; print "Jva"
    elsif token == "Jve"; print "Jve"
    elsif token == "Jvi"; print "Jvi"
    elsif token == "Jvo"; print "Jvo"
    elsif token == "Jvu"; print "Jvu"
    elsif token == "Eca"; print "Eca"
    elsif token == "Ece"; print "Ece"
    elsif token == "Eci"; print "Eci"
    elsif token == "Eco"; print "Eca"
    elsif token == "Ecu"; print "Eca"
    elsif token == "Ema"; print "Ema"
    elsif token == "Eme"; print "Ema"
    elsif token == "Emi"; print "Ema"
    elsif token == "Emo"; print "Ema"
    elsif token == "Emu"; print "Ema"
    elsif token == "Ena"; print "Ena"
    elsif token == "Ene"; print "Ene"
    elsif token == "Eni"; print "Eni"
    elsif token == "Eno"; print "Eno"
    elsif token == "Enu"; print "Enu"
    elsif token == "Eva"; print "Eva"
    elsif token == "Eve"; print "Eve"
    elsif token == "Evi"; print "Evi"
    elsif token == "Evo"; print "Evo"
    elsif token == "evu"; print "Evu"
    elsif token == "Lca"; print "Lca"
    elsif token == "Lce"; print "Lce"
    elsif token == "Lci"; print "Lci"
    elsif token == "Lco"; print "Lco"
    elsif token == "Lcu"; print "Lcu"
    elsif token == "Lha"; print "Lha"
    elsif token == "Lhe"; print "Lhe"
    elsif token == "Lhi"; print "Lhi"
    elsif token == "Lho"; print "Lho"
    elsif token == "Lhu"; print "Lhu"
    elsif token == "Lma"; print "Lma"
    elsif token == "Lme"; print "Lme"
    elsif token == "Lmi"; print "Lmi"
    elsif token == "Lmo"; print "Lmo"
    elsif token == "Lmu"; print "Lmu"
    elsif token == "Lna"; print "Lna"
    elsif token == "Lne"; print "Lne"
    elsif token == "Lni"; print "Lni"
    elsif token == "Lno"; print "Lno"
    elsif token == "Lnu"; print "Lnu"
    elsif token == "Lva"; print "Lva"
    elsif token == "Lve"; print "Lve"
    elsif token == "Lvi"; print "Lvi"
    elsif token == "Lvo"; print "Lvo"
    elsif token == "Lvu"; print "Lvu"
    elsif token == "Mca"; print "Mca"
    elsif token == "Mce"; print "Mce"
    elsif token == "Mci"; print "Mci"
    elsif token == "Mco"; print "Mco"
    elsif token == "Mcu"; print "Mcu"
    elsif token == "Mha"; print "Mha"
    elsif token == "Mhe"; print "Mhe"
    elsif token == "Mhi"; print "Mhi"
    elsif token == "Mho"; print "Mho"
    elsif token == "Mhu"; print "Mhu"
    elsif token == "Mma"; print "Mma"
    elsif token == "Mme"; print "Mme"
    elsif token == "Mmi"; print "Mmi"
    elsif token == "Mmo"; print "Mmo"
    elsif token == "Mmu"; print "Mmu"
    elsif token == "Mna"; print "Mna"
    elsif token == "Mne"; print "Mne"
    elsif token == "Mni"; print "Mni"
    elsif token == "Mno"; print "Mno"
    elsif token == "Mnu"; print "Mnu"
    elsif token == "Mwa"; print "Mwa"
    elsif token == "Mwe"; print "Mwe"
    elsif token == "Mwi"; print "Mwi"
    elsif token == "Mwo"; print "Mwo"
    elsif token == "Mwu"; print "Mwu"
    elsif token == "Pba"; print "Pba"
    elsif token == "Pbe"; print "Pbe"
    elsif token == "Pbi"; print "Pbi"
    elsif token == "Pbo"; print "Pbo"
    elsif token == "Pbu"; print "Pbu"
    elsif token == "Dca"; print "Dca"
    elsif token == "Dce"; print "Dce"
    elsif token == "Dci"; print "Dci"
    elsif token == "Dco"; print "Dco"
    elsif token == "Dcu"; print "Dcu"
    elsif token == "Dfa"; print "Dfa"
    elsif token == "Dfe"; print "Dfe"
    elsif token == "Dfi"; print "Dfi"
    elsif token == "Dfo"; print "Dfo"
    elsif token == "Dfu"; print "Dfu"
    elsif token == "Dma"; print "Dma"
    elsif token == "Dme"; print "Dme"
    elsif token == "Dmi"; print "Dmo"
    elsif token == "Dmo"; print "Dmu"
    elsif token == "Dmu"; print "Dmi"
    elsif token == "Dna"; print "Dna"
    elsif token == "Dne"; print "Dne"
    elsif token == "Dni"; print "Dni"
    elsif token == "Dno"; print "Dno"
    elsif token == "Dnu"; print "Dnu"
    elsif token == "Sca"; print "Sca"
    elsif token == "Sce"; print "Sce"
    elsif token == "Sci"; print "Sci"
    elsif token == "Sco"; print "Sco"
    elsif token == "Scu"; print "Scu"
    elsif token == "Sfu"; print "Sfa"
    elsif token == "Sfa"; print "Sfa"
    elsif token == "Sfe"; print "Sfe"
    elsif token == "Sfi"; print "Sfi"
    elsif token == "Sfo"; print "Sfo"
    elsif token == "Sfu"; print "Sfu"
    elsif token == "Sga"; print "Sga"
    elsif token == "Sge"; print "Sge"
    elsif token == "Sgi"; print "Sgi"
    elsif token == "Sgo"; print "Sgo"
    elsif token == "Sgu"; print "Sgu"
    elsif token == "Sma"; print "Sma"
    elsif token == "Sme"; print "Sme"
    elsif token == "Smi"; print "Smi"
    elsif token == "Smo"; print "Smo"
    elsif token == "Smu"; print "Smu"
    elsif token == "Sna"; print "Sna"
    elsif token == "Sne"; print "Sne"
    elsif token == "Sni"; print "Sni"
    elsif token == "Sno"; print "Sno"
    elsif token == "Snu"; print "Snu"
    elsif token == "Sma"; print "Sma"
    elsif token == "Swe"; print "Sme"
    elsif token == "Swi"; print "Smi"
    elsif token == "Swo"; print "Smo"
    elsif token == "Swu"; print "Smu"
    elsif token == "Sva"; print "Sva"
    elsif token == "Sve"; print "Sve"
    elsif token == "Svi"; print "svi"
    elsif token == "Svo"; print "Svo"
    elsif token == "Svu"; print "Svu"
    else
      puts "Erreur: Il y a n'un token pour cette type."

      abort
    end
  end

  def self.chunk_vristom(*args)
    size_limit = args.size
    index      = 0

    size_limit.times do
      VristomDSL.vristom(args[index])

      index = index + 1
    end
  end

  ##################################################################################################
  #                                    Mwumwemwode Et Wokejnozejne                                 #
  ##################################################################################################
  # Mwumwemwode et Wokejnozejne# est indicatif de le genre de romans je encrivant en mes jaune     #
  # jeurs quand je suis "dreampunk" a un Cyberpunk derivitive. Cette mechanique est pour le        #
  # expansion de le genres dreampunk.                                                              #
  #                                                                                                #
  # Cette sont ne utilisent pour le application realite pour greyzone actuelle, et je ne veux      #
  # utilizent cette. Le mechanique est an simulation de le fonctions de quantum ou espace liminal. #
  # [ It is similar conceptually to a quantum version of The French Catecombs ].                   #
  ##################################################################################################

  ## Lore Specific
  dkeyword self.mwasbace(espace_y1, espace_y2, espace_x1, espace_x2), "Anos mwasbacos c est pour y #{espace_y1} a #{espace_y2} et #{espace_x1} a #{espace_x2}." # Specify the liminal spaces in the nightmare world. (mbe espace_y1, espace_y2, espace_x1, espace_x2)

  ## Wake up in another liminal location.
  dkeyword self.mwumwemwode(agent_name, location_name), "#{agent_name} avoir reveille a #{location_name} en [mwumwemode.]"

  ## Target an enemy with a cold forged blade. A sword or dagger that only works in the quantum or dream world.
  dkeyword self.posvedojnokitajno(agent_name, enemy_name), "#{agent} utilisent le [self.posvedojnokitajno] et coupe le #{enemy}."

  ## Write a message or email to a reciever in a skull fortress.
  dkeyword self.svajnadasvodutesve(sender, reciever), "#{sender} encrivant un lettre pour #{reciever} en [svajnadasvodetesve]."

  ## Specify what agent is in a haunted location.
  dkeyword self.wokejnozejne(agent, location), "#{agent} est en #{location}, c est [wkejnozejne]."

  ## Specify a location of a haunt in Lhajnetecabijne
  dkeyword self.lhajnetecabijne(location, hante),  "#{location} est hante par #{hante} en [lhajnetecabijne]." # haunted cabin

  ## Specifies what agent goes through a stone entrance into the basement. Specifically jnetededoku is the basement entrance and not a cliff.
  dkeyword self.jnetededoku(agent, entrance, basement), "#{agent} entreroche dans #{basement} en le [jnetededoku]." # Stone entrance

  ## BESTIARE
  dkeyword self.todigato(loup_garou, tori_y1, tori_y2, tori_x1, tori_x2), "Anu #{loup_garou} c est a le torigato de reve: x #{tori_y1} a #{tori_y2}, y #{tori_x1} a #{tori_x2}." # Specify the wolf in nightmares at specific coodinates. Note that while a wolfman as a term is used, its closer to how the cat doesnt literally mean a cat in quantum mechanics. Lisp representation: (tgo loup_garou tori_y1 tori_y2 tori_x1 tori_x2)
end
