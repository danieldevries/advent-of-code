#input = 'aaa: you hhh
#you: bbb ccc
#bbb: ddd eee
#ccc: ddd eee fff
#ddd: ggg
#eee: out
#fff: out
#ggg: out
#hhh: ccc fff iii
#iii: out'.split("\n")

def dfs(n, nbs, v, val, out)
  v[n] = true
  val[n] ||= 0

  if nbs[n]
    nbs[n].each do |nb|
      next if v[nb]

      dfs(nb, nbs, v, val, out)
    end

    nbs[n].each do |nb|
      val[n] = 1 if nb == out
      val[n] += val[nb] if val[nb] && v[nb]
    end
  end
end

input
  .each_with_object({}) do |line, nbs|
    n = line.split(':').first
    nbz = line.split(': ').last.split(' ')
    nbs[n] = nbz
  end
    .tap do |nbs|
      s = "you"
      q = [s]
      res = 0

      while q.any?
        f = q.shift
        res += 1 if f == 'out'
        next unless nbs[f]

        nbs[f].each do |nb|
          q << nb
        end
      end

      puts "Part I: %d" % res
    end

input
  .each_with_object({}) do |line, nbs|
    n = line.split(':').first
    nbz = line.split(': ').last.split(' ')
    nbs[n] = nbz
  end
    .tap do |nbs|
      s = 'svr'
      val = {}

      out = 'out'
      dfs(s, nbs, {}, val, out) # Getting the number of path from 'dac' to 'out'
      a = val['dac']

      out = 'dac'
      val = {}
      dfs(s, nbs, {}, val, out) # Getting the number of path from 'fft' to 'dac'

      b = val['fft']

      out = 'fft'
      val = {}
      dfs(s, nbs, {}, val, out) # Getting the number of path from 'svr' to 'fft'
      c = val['svr']

      puts "Part II: #{a * b * c}"
    end
