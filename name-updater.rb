path = '/Users/rob/dev/project_euler'
Dir.chdir(path)
filenames = Dir['problem*']

filenames.each do |fn|
  new_name = fn.sub(/problem(\d\d)\.(rb|java|class|hs)/, 'problem0\1.\2')
  new_name.sub!(/problem/, 'euler_')
  puts new_name
  File.rename(fn, new_name)
end