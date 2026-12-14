# overview api

## v1

### 预约汇总

`GET management/overview`（需 `overview` 权限）

```ts
{
  future: { people: number; cameras: number };
  month:  { people: number; cameras: number };
  days: { date: string /* yyyy-MM-dd，东京营业日 */; people: number; cameras: number }[];
}
```

- `people == 0` 的日子客户端丢弃；日期按东京日历日解释，不做时区换算。

### 当地天气（第三方）

`GET https://api.open-meteo.com/v1/forecast`，走**不带业务凭据**的公共通道。

```
latitude, longitude,
current=temperature_2m,weather_code,wind_speed_10m,wind_direction_10m,is_day,
wind_speed_unit=ms, timeformat=unixtime, forecast_days=1
```

响应取 `current.{temperature_2m, weather_code, wind_speed_10m, wind_direction_10m, is_day, time}`。
