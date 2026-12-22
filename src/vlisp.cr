macro dkeyword(name, content)
  def {{name}}
    {{content}}
  end
end

dkeyword    enc(input), print input
dkeyword  enclg(input), puts  input

dkeyword    ne(fn, sn), "Ne #{fn} ou #{fn}, "
dkeyword      mais(tn), "mais c est #{tn}."

dkeyword    cette(n, c), "Cette #{n} est un #{c}."
dkeyword maisette(n, c), "Mais cette #{n} est un #{c}."

dkeyword    sinon(n, cu, cd, ct), "Sinon cette #{n} n est un #{cu} ou #{cd}, mais c est un #{ct}."

dkeyword nliste(fn, sn), ["Ne", fn, "ou", "sn"]
dkeyword     mliste(tn), [":", tn]

dkeyword cette_liste(n, c), [   "Cette", n, "est", "un", c, "."]
dkeyword maisette_liste(n, c), ["Maisette", n, "est", "un", c, "."]

dkeyword sinon_liste(n, cu, cd, ct), ["Sinon", "n est", "un", cu, "ou", "cd", "mais", "c est", "un", ct, "."]

## Basic Grammar
dkeyword osv(o, s, v), "(osv #{o} #{s} #{v})"
dkeyword sov(s, o, v), "(sov #{s} #{o} #{v})"
dkeyword vos(v, o, s), "(vos #{v} #{o} #{s})"

## Uncertain Use
dkeyword vso(v, o, s), "(vso #{v} #{s} #{o})"

## Lists
dkeyword liste(*indices), indices

## Specialized Types
dkeyword pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
dkeyword ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
dkeyword pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
dkeyword ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
dkeyword pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
dkeyword ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

## Matrice
dkeyword matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
### Selectors
dkeyword row(a, b, c), [a, b, c].sample
dkeyword col(a, b, c), [a, b, c].sample
dkeyword arr(a, b, c), [a, b, c].sample

## Liminal Selector
dkeyword lim(a, b), [a, b].sample

## Basic Math
dkeyword add(fn, sn), enclg(fn + sn)
dkeyword sub(fn, sn), enclg(fn - sn)
dkeyword div(fn, sn), enclg(fn / sn)
dkeyword mul(fn, sn), enclg(fn * sn)
dkeyword mod(fn, sn), enclg(fn % sn)

## Complex Math
dkeyword expo(fn, sn), enclg(fn ** sn)
dkeyword gcb(bit_size), enclg(bit_size)
dkeyword gcc(bit_size, channel_count), enclg((bit_size ** 2) * channel_count)

### Convert probability to odds
dkeyword cvo(probability, from_one), enclg(div(from_one, probability))

## Player Mechanics
dkeyword plure(player, enemy_name), enclg("#{player} has lured #{enemy_name} in their direction.")
dkeyword pstun(player, enemy_name), enclg("#{player} has stunned #{enemy_name} temporarily.")
dkeyword ptrap(player, enemy_name, location), enclg("#{player} has trapped #{enemy_name} in #{location}.")

## Gribatomaton Mechanics
dkeyword plure(gribatoma, enemy_name), enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
dkeyword pstun(gribatoma, enemy_name), enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
dkeyword ptrap(gribatoma, enemy_name, location), enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

## Enemy Mechanics
dkeyword plure(enemy_name, player), enclg("#{enemy_name} has lured #{player} in their direction.")
dkeyword pstun(enemy_name, player), enclg("#{enemy_name} has stunned #{player} temporarily.")
dkeyword ptrap(enemy_name, player, location), enclg("#{enemy_name} has trapped #{player} in #{location}.")

## List types
dkeyword ristom(*args), args

## Verify Ristoms
def vristom(token)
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
    puts "Erreur: Il y a ne un token pour cette type."

    abort
  end
end

def chunk_vristom(*args)
  size_limit = args.size
  index      = 0

  size_limit.times do
    vristom(args[index])

    index = index + 1
  end
end

# Conlang Specific Derivitives
dkeyword jnalhetiko(fn, sn), fn / sn
dkeyword mwedugujnomwediko(fn, sn), fn + sn
dkeyword sfabojnomwediko(fn, sn), fn - sn

def vristom_script
  file_name = ARGV[0].to_s

  script      = File.read_lines("#{file_name}")
  total_lines = script.size.to_i
  index = 0

  total_lines.times do
    current_line = script[index].chomp

    vristom_lisp(current_line)

    index = index + 1
  end
end

def repl
  puts "Welcome to Vristom Lisp, compiled on Linux."

  loop do
    print " >>> "; input = gets.not_nil!.chomp

    if input == "(exit)"
      abort
    end

    vristom_lisp(input)
  end
end

def vristom_lisp(statement)
  statement = statement.split(" ")

  last_token = statement[-1][-1]

  if last_token == ')'
    # Parser happens here
    if    statement[0] == "(add"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      add(fn, sn)
    elsif statement[0] == "(sub"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      sub(fn, sn)
    elsif statement[0] == "(div"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      div(fn, sn)
    elsif statement[0] == "(mul"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      mul(fn, sn)
    elsif statement[0] == "(mod"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      mod(fn, sn)
    elsif statement[0] == "(exp"
      fn = statement[1].to_i
      sn = statement[2].tr ")", ""

      sn = sn.to_i

      expo(fn, sn)
    elsif statement[0] == "(gcb"
      byte_size = statement[1].tr ")", ""
      byte_size = byte_size.to_i

      gcb(byte_size)
    elsif statement[0] == "(gcc"
      byte_size     = statement[1].to_i
      channel_count = statement[2].tr ")", ""

      channel_count = channel_count.to_i

      gcb(byte_size)

    #################################################################################################
    #                                  String And Ristom Manipulation                               #
    #################################################################################################
    elsif statement[0] == "(enc"
      size_limit = statement.size
      index = 0

      size_limit.times do
        if    statement[index] == "(enc"
        else
          print statement[index].tr ")", ""
          print " "
        end
        index = index + 1
      end
    elsif statement[0] == "(enclg"
      size_limit = statement.size
      index = 0

      size_limit.times do
        if    statement[index] == "(enclg"
        else
          print statement[index].tr ")", ""
          print " "
        end

        index = index + 1
      end

      puts " "
    elsif statement[0] == "(ne"
      first_noun  = statement[1]
      second_noun = statement[2].tr ")", ""

      ne(first_noun, second_noun)

    elsif statement[0] == "(mais"
      third_noun = statement[1].tr ")", ""

      mais(third_noun)
    elsif statement[0] == "(cette"
      n = statement[1]
      c = statement[2].tr ")", ""

      cette(n, c)
    elsif statement[0] == "(maisette"
      n = statement[1]
      c = statement[2].tr ")", ""

      maisette(n, c)
    elsif statement[0] == "(sinon"
      n  = statement[1]
      cu = statement[2]
      cd = statement[3]
      ct = statement[4].tr ")", ""

      sinon(n, cu, cd, ct)

    ## List Formats
    elsif statement[0] == "(nliste"
      fn = statement[1]
      sn = statement[2].tr ")", ""

      nliste(fn, sn)
    elsif statement[0] == "(mliste"
      tn = statement[1].tr ")", ""

      mliste(tn)
    elsif statement[0] == "(cette_liste"
      n = statement[1]
      c = statement[2].tr ")", ""

      enc(cette_liste(n, c))
    elsif statement[0] == "(maisette_list"
      n = statement[1]
      c = statement[2].tr ")", ""

      enc(maisette_liste(n, c))
    elsif statement[0] == "(sinon_liste"
      n  = statement[1]
      cu = statement[2]
      cd = statement[3]
      ct = statement[4].tr ")", ""

      enclg(sinon_liste(n, cu, cd, ct))

    #################################################################################################
    #                                       Pasi Transpilation                                      #
    #################################################################################################
    # This sub language is designed for transpiling to Pasi script, and must follow the multi word  #
    # order format.                                                                                 #
    #################################################################################################
    elsif statement[0] == "(osv"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(osv(first, second, third))
    elsif statement[0] == "(sov"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(sov(first, second, third))
    elsif statement[0] == "(vos"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(vos(first, second, third))
    elsif statement[0] == "(vso"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(vso(first, second, third))
    elsif statement[0] == "(pgramo"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(pgramo(first, second, third))
    elsif statement[0] == "(pgrams"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(pgrams(first, second, third))
    elsif statement[0] == "(pgramv"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(pgramv(first, second, third))
    elsif statement[0] == "(ntupeo"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(ntupeo(first, second, third))
    elsif statement[0] == "(ntupes"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(ntupes(first, second, third))
    elsif statement[0] == "(ntupev"
      first  = statement[1]
      second = statement[2]
      third  = statement[3].tr ")", ""

      enclg(ntupev(first, second, third))

    #################################################################################################
    #                                      Ristom, or Risutomitsu                                   #
    #################################################################################################
    # Ristoms are an experimental datatype that is similar in concept to strings, except that it    #
    # evaluates sets of two to three bytes at a time, and rejects single character intervals. This  #
    # language is intentionally made to not support quotation.                                      #
    #################################################################################################
    elsif statement[0] == "(ristom"
      size_limit = statement.size
      index = 0

      size_limit.times do
        if statement[index] == "(ristom"
        else
          token = statement[index].tr ")", ""

          chunk_vristom
        end
      end

      print " "
    elsif statement[0] == "(ristomlg"
      size_limit = statement.size
      index = 0

      size_limit.times do
        if statement[index] == "(ristomlg"
        else
          token = statement[index].tr ")", ""

          chunk_vristom
        end
      end

      print " "

    #################################################################################################
    #                                           Game Mechanics                                      #
    #################################################################################################
    # These cover the basic stealth mechanics of Lhacurimosa games, so I dont have to keep making   #
    # the same mechanics every single time.                                                         #
    #################################################################################################
    # elsif statement[0] == "(plure"
    # elsif statement[0] == "(pstun"
    # elsif statement[0] == "(ptrap"
    # elsif statement[0] == "(glure"
    # elsif statement[0] == "(gstun"
    # elsif statement[0] == "(gtrap"
    # elsif statement[0] == "(elure"
    # elsif statement[0] == "(estun"
    # elsif statement[0] == "(etrap"
    else
      puts "Erreur: Il y n est un fonction."
    end
  elsif statement[0][0] == '#'
  elsif statement[0][0] == ';'
  elsif    statement[0] == "--"
  elsif    statement[0] == "//"
  elsif    statement[0] == "
"
  else
    puts "Improperly closed function."
  end
end
