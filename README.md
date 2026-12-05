# vote
[Ajax on Rails](http://www.uwplatt.edu/files/csse/tools/ruby/rails/ajax-rails.html)

## 使い方
```sh
% bin/setup --skip-server
% bin/rails server
```

- `/questions` で質問 (受付期間つき) を、`/voters` で投票者を登録する
- `/vote` でログインして投票する

## テスト
```sh
% bin/rails test
% bin/rails test:system  # Chrome が必要
```
