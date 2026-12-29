# Configurable Property Reference

Total granular properties defined: `500` across `50` groups.

Every configurable property below defines an explicit type, units, validation range, default semantics, mutability, permissions, roles, replication, failure and reset behaviour, usage example, and distinct positive/negative conformance test IDs.

## AISetPerceptionConfig

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AISetPerceptionConfig.sightRangeMetres` | `Forma.AI.SetPerceptionConfig` → `config.sightRangeMetres` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-AISetPerceptionConfig-sightRangeMetres`, `prop-reject-AISetPerceptionConfig-sightRangeMetres`
`AISetPerceptionConfig.sightFovDegrees` | `Forma.AI.SetPerceptionConfig` → `config.sightFovDegrees` | `number` | degrees | [0, 180] | authority_write | standalone, server | `prop-accept-AISetPerceptionConfig-sightFovDegrees`, `prop-reject-AISetPerceptionConfig-sightFovDegrees`
`AISetPerceptionConfig.hearingRangeMetres` | `Forma.AI.SetPerceptionConfig` → `config.hearingRangeMetres` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-AISetPerceptionConfig-hearingRangeMetres`, `prop-reject-AISetPerceptionConfig-hearingRangeMetres`
`AISetPerceptionConfig.memorySeconds` | `Forma.AI.SetPerceptionConfig` → `config.memorySeconds` | `number` | s | [0, 86400] | authority_write | standalone, server | `prop-accept-AISetPerceptionConfig-memorySeconds`, `prop-reject-AISetPerceptionConfig-memorySeconds`
`AISetPerceptionConfig.alertnessDecay` | `Forma.AI.SetPerceptionConfig` → `config.alertnessDecay` | `number` | ratio | [0, 10] | authority_write | standalone, server | `prop-accept-AISetPerceptionConfig-alertnessDecay`, `prop-reject-AISetPerceptionConfig-alertnessDecay`

## AISetPopulation

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AISetPopulation.zoneId` | `Forma.AI.SetPopulation` → `config.zoneId` | `string` | UTF-8 bytes | 1..64, no control characters, approved zoneId | authority_write | standalone, server | `prop-accept-AISetPopulation-zoneId`, `prop-reject-AISetPopulation-zoneId`
`AISetPopulation.pedestrianDensity` | `Forma.AI.SetPopulation` → `config.pedestrianDensity` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-AISetPopulation-pedestrianDensity`, `prop-reject-AISetPopulation-pedestrianDensity`
`AISetPopulation.trafficDensity` | `Forma.AI.SetPopulation` → `config.trafficDensity` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-AISetPopulation-trafficDensity`, `prop-reject-AISetPopulation-trafficDensity`
`AISetPopulation.maxActiveNpcs` | `Forma.AI.SetPopulation` → `config.maxActiveNpcs` | `integer` | count | [0, 1024] | authority_write | standalone, server | `prop-accept-AISetPopulation-maxActiveNpcs`, `prop-reject-AISetPopulation-maxActiveNpcs`
`AISetPopulation.maxActiveVehicles` | `Forma.AI.SetPopulation` → `config.maxActiveVehicles` | `integer` | count | [0, 1024] | authority_write | standalone, server | `prop-accept-AISetPopulation-maxActiveVehicles`, `prop-reject-AISetPopulation-maxActiveVehicles`

## AnimationControl

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AnimationControl.paused` | `Forma.Animation.Control` → `patch.paused` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationControl-paused`, `prop-reject-AnimationControl-paused`
`AnimationControl.rate` | `Forma.Animation.Control` → `patch.rate` | `number` | ratio | [0.25, 2] | read_write | standalone, client | `prop-accept-AnimationControl-rate`, `prop-reject-AnimationControl-rate`
`AnimationControl.seconds` | `Forma.Animation.Control` → `patch.seconds` | `number` | s | [0, 86400] | read_write | standalone, client | `prop-accept-AnimationControl-seconds`, `prop-reject-AnimationControl-seconds`
`AnimationControl.section` | `Forma.Animation.Control` → `patch.section` | `string` | UTF-8 bytes | 1..64, no control characters, approved section | read_write | standalone, client | `prop-accept-AnimationControl-section`, `prop-reject-AnimationControl-section`
`AnimationControl.weight` | `Forma.Animation.Control` → `patch.weight` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-AnimationControl-weight`, `prop-reject-AnimationControl-weight`

## AnimationPlayMontage

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AnimationPlayMontage.rate` | `Forma.Animation.PlayMontage` → `options.rate` | `number` | ratio | [0.25, 2] | read_write | standalone, client | `prop-accept-AnimationPlayMontage-rate`, `prop-reject-AnimationPlayMontage-rate`
`AnimationPlayMontage.blendMs` | `Forma.Animation.PlayMontage` → `options.blendMs` | `integer` | ms | [0, 2000] | read_write | standalone, client | `prop-accept-AnimationPlayMontage-blendMs`, `prop-reject-AnimationPlayMontage-blendMs`
`AnimationPlayMontage.loop` | `Forma.Animation.PlayMontage` → `options.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayMontage-loop`, `prop-reject-AnimationPlayMontage-loop`
`AnimationPlayMontage.layer` | `Forma.Animation.PlayMontage` → `options.layer` | `string` | UTF-8 bytes | 1..64, no control characters, approved layer | read_write | standalone, client | `prop-accept-AnimationPlayMontage-layer`, `prop-reject-AnimationPlayMontage-layer`
`AnimationPlayMontage.section` | `Forma.Animation.PlayMontage` → `options.section` | `string` | UTF-8 bytes | 1..64, no control characters, approved section | read_write | standalone, client | `prop-accept-AnimationPlayMontage-section`, `prop-reject-AnimationPlayMontage-section`
`AnimationPlayMontage.blendOutMs` | `Forma.Animation.PlayMontage` → `options.blendOutMs` | `integer` | ms | [0, 2000] | read_write | standalone, client | `prop-accept-AnimationPlayMontage-blendOutMs`, `prop-reject-AnimationPlayMontage-blendOutMs`
`AnimationPlayMontage.blendCurve` | `Forma.Animation.PlayMontage` → `options.blendCurve` | `FormaCurve` | normalized blend | 2..16 strictly increasing keys, linear, see simulation rules | read_write | standalone, client | `prop-accept-AnimationPlayMontage-blendCurve`, `prop-reject-AnimationPlayMontage-blendCurve`
`AnimationPlayMontage.mask` | `Forma.Animation.PlayMontage` → `options.mask` | `FormaAssetId` | asset ID | cooked compatible mask in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayMontage-mask`, `prop-reject-AnimationPlayMontage-mask`
`AnimationPlayMontage.group` | `Forma.Animation.PlayMontage` → `options.group` | `string` | UTF-8 bytes | 1..64, no control characters, approved group | read_write | standalone, client | `prop-accept-AnimationPlayMontage-group`, `prop-reject-AnimationPlayMontage-group`
`AnimationPlayMontage.slot` | `Forma.Animation.PlayMontage` → `options.slot` | `string` | UTF-8 bytes | 1..64, no control characters, approved slot | read_write | standalone, client | `prop-accept-AnimationPlayMontage-slot`, `prop-reject-AnimationPlayMontage-slot`
`AnimationPlayMontage.additive` | `Forma.Animation.PlayMontage` → `options.additive` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayMontage-additive`, `prop-reject-AnimationPlayMontage-additive`
`AnimationPlayMontage.reverse` | `Forma.Animation.PlayMontage` → `options.reverse` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayMontage-reverse`, `prop-reject-AnimationPlayMontage-reverse`
`AnimationPlayMontage.syncGroup` | `Forma.Animation.PlayMontage` → `options.syncGroup` | `string` | UTF-8 bytes | 1..64, no control characters, approved syncGroup | read_write | standalone, client | `prop-accept-AnimationPlayMontage-syncGroup`, `prop-reject-AnimationPlayMontage-syncGroup`
`AnimationPlayMontage.nextSection` | `Forma.Animation.PlayMontage` → `options.nextSection` | `string` | UTF-8 bytes | 1..64, no control characters, approved nextSection | read_write | standalone, client | `prop-accept-AnimationPlayMontage-nextSection`, `prop-reject-AnimationPlayMontage-nextSection`
`AnimationPlayMontage.aimOffset` | `Forma.Animation.PlayMontage` → `options.aimOffset` | `FormaAssetId` | asset ID | cooked compatible aimOffset in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayMontage-aimOffset`, `prop-reject-AnimationPlayMontage-aimOffset`
`AnimationPlayMontage.equipment` | `Forma.Animation.PlayMontage` → `options.equipment` | `FormaAssetId` | asset ID | cooked compatible equipment in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayMontage-equipment`, `prop-reject-AnimationPlayMontage-equipment`

## AnimationPlayOn

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AnimationPlayOn.rate` | `Forma.Animation.PlayOn` → `options.rate` | `number` | ratio | [0.25, 2] | read_write | standalone, client | `prop-accept-AnimationPlayOn-rate`, `prop-reject-AnimationPlayOn-rate`
`AnimationPlayOn.blendMs` | `Forma.Animation.PlayOn` → `options.blendMs` | `integer` | ms | [0, 2000] | read_write | standalone, client | `prop-accept-AnimationPlayOn-blendMs`, `prop-reject-AnimationPlayOn-blendMs`
`AnimationPlayOn.loop` | `Forma.Animation.PlayOn` → `options.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayOn-loop`, `prop-reject-AnimationPlayOn-loop`
`AnimationPlayOn.layer` | `Forma.Animation.PlayOn` → `options.layer` | `string` | UTF-8 bytes | 1..64, no control characters, approved layer | read_write | standalone, client | `prop-accept-AnimationPlayOn-layer`, `prop-reject-AnimationPlayOn-layer`
`AnimationPlayOn.section` | `Forma.Animation.PlayOn` → `options.section` | `string` | UTF-8 bytes | 1..64, no control characters, approved section | read_write | standalone, client | `prop-accept-AnimationPlayOn-section`, `prop-reject-AnimationPlayOn-section`
`AnimationPlayOn.blendOutMs` | `Forma.Animation.PlayOn` → `options.blendOutMs` | `integer` | ms | [0, 2000] | read_write | standalone, client | `prop-accept-AnimationPlayOn-blendOutMs`, `prop-reject-AnimationPlayOn-blendOutMs`
`AnimationPlayOn.blendCurve` | `Forma.Animation.PlayOn` → `options.blendCurve` | `FormaCurve` | normalized blend | 2..16 strictly increasing keys, linear, see simulation rules | read_write | standalone, client | `prop-accept-AnimationPlayOn-blendCurve`, `prop-reject-AnimationPlayOn-blendCurve`
`AnimationPlayOn.mask` | `Forma.Animation.PlayOn` → `options.mask` | `FormaAssetId` | asset ID | cooked compatible mask in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayOn-mask`, `prop-reject-AnimationPlayOn-mask`
`AnimationPlayOn.group` | `Forma.Animation.PlayOn` → `options.group` | `string` | UTF-8 bytes | 1..64, no control characters, approved group | read_write | standalone, client | `prop-accept-AnimationPlayOn-group`, `prop-reject-AnimationPlayOn-group`
`AnimationPlayOn.slot` | `Forma.Animation.PlayOn` → `options.slot` | `string` | UTF-8 bytes | 1..64, no control characters, approved slot | read_write | standalone, client | `prop-accept-AnimationPlayOn-slot`, `prop-reject-AnimationPlayOn-slot`
`AnimationPlayOn.additive` | `Forma.Animation.PlayOn` → `options.additive` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayOn-additive`, `prop-reject-AnimationPlayOn-additive`
`AnimationPlayOn.reverse` | `Forma.Animation.PlayOn` → `options.reverse` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AnimationPlayOn-reverse`, `prop-reject-AnimationPlayOn-reverse`
`AnimationPlayOn.syncGroup` | `Forma.Animation.PlayOn` → `options.syncGroup` | `string` | UTF-8 bytes | 1..64, no control characters, approved syncGroup | read_write | standalone, client | `prop-accept-AnimationPlayOn-syncGroup`, `prop-reject-AnimationPlayOn-syncGroup`
`AnimationPlayOn.nextSection` | `Forma.Animation.PlayOn` → `options.nextSection` | `string` | UTF-8 bytes | 1..64, no control characters, approved nextSection | read_write | standalone, client | `prop-accept-AnimationPlayOn-nextSection`, `prop-reject-AnimationPlayOn-nextSection`
`AnimationPlayOn.aimOffset` | `Forma.Animation.PlayOn` → `options.aimOffset` | `FormaAssetId` | asset ID | cooked compatible aimOffset in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayOn-aimOffset`, `prop-reject-AnimationPlayOn-aimOffset`
`AnimationPlayOn.equipment` | `Forma.Animation.PlayOn` → `options.equipment` | `FormaAssetId` | asset ID | cooked compatible equipment in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AnimationPlayOn-equipment`, `prop-reject-AnimationPlayOn-equipment`

## AppearanceApply

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AppearanceApply.hair` | `Forma.Appearance.Apply` → `patch.hair` | `FormaAssetId` | asset ID | cooked compatible hair in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-AppearanceApply-hair`, `prop-reject-AppearanceApply-hair`
`AppearanceApply.skin` | `Forma.Appearance.Apply` → `patch.skin` | `FormaAssetId` | asset ID | cooked compatible skin in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-AppearanceApply-skin`, `prop-reject-AppearanceApply-skin`
`AppearanceApply.eyes` | `Forma.Appearance.Apply` → `patch.eyes` | `FormaAssetId` | asset ID | cooked compatible eyes in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-AppearanceApply-eyes`, `prop-reject-AppearanceApply-eyes`
`AppearanceApply.sliders` | `Forma.Appearance.Apply` → `patch.sliders` | `table<string,number>` | normalized | 1..64 cooked morph IDs, values [-1,1] | authority_write | standalone, server | `prop-accept-AppearanceApply-sliders`, `prop-reject-AppearanceApply-sliders`
`AppearanceApply.outfit` | `Forma.Appearance.Apply` → `patch.outfit` | `FormaAssetId` | asset ID | cooked compatible outfit in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-AppearanceApply-outfit`, `prop-reject-AppearanceApply-outfit`

## AudioAttach

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AudioAttach.pitch` | `Forma.Audio.Attach` → `options.pitch` | `number` | ratio | [0.5, 2] | read_write | standalone, client | `prop-accept-AudioAttach-pitch`, `prop-reject-AudioAttach-pitch`
`AudioAttach.loop` | `Forma.Audio.Attach` → `options.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AudioAttach-loop`, `prop-reject-AudioAttach-loop`
`AudioAttach.fadeMs` | `Forma.Audio.Attach` → `options.fadeMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-AudioAttach-fadeMs`, `prop-reject-AudioAttach-fadeMs`
`AudioAttach.category` | `Forma.Audio.Attach` → `options.category` | `string` | UTF-8 bytes | 1..64, no control characters, approved category | read_write | standalone, client | `prop-accept-AudioAttach-category`, `prop-reject-AudioAttach-category`

## AudioControl

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AudioControl.paused` | `Forma.Audio.Control` → `patch.paused` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AudioControl-paused`, `prop-reject-AudioControl-paused`
`AudioControl.pitch` | `Forma.Audio.Control` → `patch.pitch` | `number` | ratio | [0.5, 2] | read_write | standalone, client | `prop-accept-AudioControl-pitch`, `prop-reject-AudioControl-pitch`
`AudioControl.gain` | `Forma.Audio.Control` → `patch.gain` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-AudioControl-gain`, `prop-reject-AudioControl-gain`
`AudioControl.fadeMs` | `Forma.Audio.Control` → `patch.fadeMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-AudioControl-fadeMs`, `prop-reject-AudioControl-fadeMs`
`AudioControl.attenuation` | `Forma.Audio.Control` → `patch.attenuation` | `FormaAssetId` | asset ID | cooked compatible attenuation in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AudioControl-attenuation`, `prop-reject-AudioControl-attenuation`
`AudioControl.rate` | `Forma.Audio.Control` → `patch.rate` | `number` | ratio | [0.25, 2] | read_write | standalone, client | `prop-accept-AudioControl-rate`, `prop-reject-AudioControl-rate`
`AudioControl.occlusion` | `Forma.Audio.Control` → `patch.occlusion` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AudioControl-occlusion`, `prop-reject-AudioControl-occlusion`
`AudioControl.reverb` | `Forma.Audio.Control` → `patch.reverb` | `FormaAssetId` | asset ID | cooked compatible reverb in the signed fixture catalogue | read_write | standalone, client | `prop-accept-AudioControl-reverb`, `prop-reject-AudioControl-reverb`
`AudioControl.seconds` | `Forma.Audio.Control` → `patch.seconds` | `number` | s | [0, 86400] | read_write | standalone, client | `prop-accept-AudioControl-seconds`, `prop-reject-AudioControl-seconds`
`AudioControl.fadeOutMs` | `Forma.Audio.Control` → `patch.fadeOutMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-AudioControl-fadeOutMs`, `prop-reject-AudioControl-fadeOutMs`

## AudioPlayLocal

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AudioPlayLocal.pitch` | `Forma.Audio.PlayLocal` → `options.pitch` | `number` | ratio | [0.5, 2] | read_write | standalone, client | `prop-accept-AudioPlayLocal-pitch`, `prop-reject-AudioPlayLocal-pitch`
`AudioPlayLocal.loop` | `Forma.Audio.PlayLocal` → `options.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AudioPlayLocal-loop`, `prop-reject-AudioPlayLocal-loop`
`AudioPlayLocal.fadeMs` | `Forma.Audio.PlayLocal` → `options.fadeMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-AudioPlayLocal-fadeMs`, `prop-reject-AudioPlayLocal-fadeMs`
`AudioPlayLocal.category` | `Forma.Audio.PlayLocal` → `options.category` | `string` | UTF-8 bytes | 1..64, no control characters, approved category | read_write | standalone, client | `prop-accept-AudioPlayLocal-category`, `prop-reject-AudioPlayLocal-category`

## AudioPlayLoop

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`AudioPlayLoop.pitch` | `Forma.Audio.PlayLoop` → `options.pitch` | `number` | ratio | [0.5, 2] | read_write | standalone, client | `prop-accept-AudioPlayLoop-pitch`, `prop-reject-AudioPlayLoop-pitch`
`AudioPlayLoop.loop` | `Forma.Audio.PlayLoop` → `options.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-AudioPlayLoop-loop`, `prop-reject-AudioPlayLoop-loop`
`AudioPlayLoop.fadeMs` | `Forma.Audio.PlayLoop` → `options.fadeMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-AudioPlayLoop-fadeMs`, `prop-reject-AudioPlayLoop-fadeMs`
`AudioPlayLoop.category` | `Forma.Audio.PlayLoop` → `options.category` | `string` | UTF-8 bytes | 1..64, no control characters, approved category | read_write | standalone, client | `prop-accept-AudioPlayLoop-category`, `prop-reject-AudioPlayLoop-category`

## Camera

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`Camera.fov` | `Forma.Camera.Configure` → `config.fov` | `number` | degrees | (1, 179) clamped by comfort settings | overrideable | standalone, client | `prop-accept-Camera-fov`, `prop-reject-Camera-fov`
`Camera.zoom` | `Forma.Camera.Configure` → `config.zoom` | `number` | multiplier | [0.25, 10.0] | overrideable | standalone, client | `prop-accept-Camera-zoom`, `prop-reject-Camera-zoom`
`Camera.nearClip` | `Forma.Camera.Configure` → `config.nearClip` | `number` | metres | [0.02, 5.0] | overrideable | standalone, client | `prop-accept-Camera-nearClip`, `prop-reject-Camera-nearClip`
`Camera.focusDistance` | `Forma.Camera.Configure` → `config.focusDistance` | `number` | metres | [0.1, 1000] | overrideable | standalone, client | `prop-accept-Camera-focusDistance`, `prop-reject-Camera-focusDistance`
`Camera.aperture` | `Forma.Camera.Configure` → `config.aperture` | `number` | f-stop | [1.2, 22.0] | overrideable | standalone, client | `prop-accept-Camera-aperture`, `prop-reject-Camera-aperture`
`Camera.exposure` | `Forma.Camera.Configure` → `config.exposure` | `number` | EV | [-4, 4] | overrideable | standalone, client | `prop-accept-Camera-exposure`, `prop-reject-Camera-exposure`
`Camera.dofIntensity` | `Forma.Camera.Configure` → `config.dofIntensity` | `number` | fraction | [0, 1] | overrideable | standalone, client | `prop-accept-Camera-dofIntensity`, `prop-reject-Camera-dofIntensity`
`Camera.cameraLag` | `Forma.Camera.Configure` → `config.cameraLag` | `number` | speed factor | [0, 50] | overrideable | standalone, client | `prop-accept-Camera-cameraLag`, `prop-reject-Camera-cameraLag`
`Camera.rotationLag` | `Forma.Camera.Configure` → `config.rotationLag` | `number` | speed factor | [0, 50] | overrideable | standalone, client | `prop-accept-Camera-rotationLag`, `prop-reject-Camera-rotationLag`
`Camera.springArmLength` | `Forma.Camera.Configure` → `config.springArmLength` | `number` | metres | [0, 40] | overrideable | standalone, client | `prop-accept-Camera-springArmLength`, `prop-reject-Camera-springArmLength`
`Camera.collisionTest` | `Forma.Camera.Configure` → `config.collisionTest` | `boolean` | flag | true &#124; false | overrideable | standalone, client | `prop-accept-Camera-collisionTest`, `prop-reject-Camera-collisionTest`
`Camera.shoulderOffset` | `Forma.Camera.Configure` → `config.shoulderOffset` | `FormaVector3` | metres | each axis in [-3, 3] | overrideable | standalone, client | `prop-accept-Camera-shoulderOffset`, `prop-reject-Camera-shoulderOffset`
`Camera.mode` | `Forma.Camera.Configure` → `config.mode` | `FormaCameraMode` | enum | firstPerson, thirdPerson, free, orbit, follow, fixed, topDown, isometric, sideScrolling, spectator, cinematic, vehicle, drone, security | read_write | standalone, client | `prop-accept-Camera-mode`, `prop-reject-Camera-mode`
`Camera.aspectRatio` | `Forma.Camera.Configure` → `config.aspectRatio` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-Camera-aspectRatio`, `prop-reject-Camera-aspectRatio`

## CameraCreateRenderTarget

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`CameraCreateRenderTarget.resolution` | `Forma.Camera.CreateRenderTarget` → `config.resolution` | `FormaVector2` | pixels | 64..3840 by 64..2160 | read_write | standalone, client | `prop-accept-CameraCreateRenderTarget-resolution`, `prop-reject-CameraCreateRenderTarget-resolution`
`CameraCreateRenderTarget.fpsLimit` | `Forma.Camera.CreateRenderTarget` → `config.fpsLimit` | `integer` | fps | [1, 120] | read_write | standalone, client | `prop-accept-CameraCreateRenderTarget-fpsLimit`, `prop-reject-CameraCreateRenderTarget-fpsLimit`
`CameraCreateRenderTarget.fov` | `Forma.Camera.CreateRenderTarget` → `config.fov` | `number` | degrees | [5, 170] | read_write | standalone, client | `prop-accept-CameraCreateRenderTarget-fov`, `prop-reject-CameraCreateRenderTarget-fov`

## CharacterAppearance

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`CharacterAppearance.heightScale` | `Forma.Appearance.SetFeature` → `patch.heightScale` | `number` | multiplier | within body GetChannels range (typically [0.85, 1.15]) | authority_write | standalone, server | `prop-accept-CharacterAppearance-heightScale`, `prop-reject-CharacterAppearance-heightScale`
`CharacterAppearance.skinTone` | `Forma.Appearance.SetFeature` → `patch.skinTone` | `FormaColor` | RGBA [0,1] | valid cooked skin palette range | authority_write | standalone, server | `prop-accept-CharacterAppearance-skinTone`, `prop-reject-CharacterAppearance-skinTone`
`CharacterAppearance.facePreset` | `Forma.Appearance.SetFeature` → `patch.facePreset` | `FormaAssetId` | catalog asset ID | compatible cooked face preset | authority_write | standalone, server | `prop-accept-CharacterAppearance-facePreset`, `prop-reject-CharacterAppearance-facePreset`
`CharacterAppearance.eyeColor` | `Forma.Appearance.SetFeature` → `patch.eyeColor` | `FormaColor` | RGBA [0,1] | channels in [0, 1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-eyeColor`, `prop-reject-CharacterAppearance-eyeColor`
`CharacterAppearance.hairStyle` | `Forma.Appearance.SetFeature` → `patch.hairStyle` | `FormaAssetId` | catalog asset ID | compatible cooked groom/mesh | authority_write | standalone, server | `prop-accept-CharacterAppearance-hairStyle`, `prop-reject-CharacterAppearance-hairStyle`
`CharacterAppearance.hairColor` | `Forma.Appearance.SetFeature` → `patch.hairColor` | `FormaColor` | RGBA [0,1] | channels in [0, 1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-hairColor`, `prop-reject-CharacterAppearance-hairColor`
`CharacterAppearance.facialHairStyle` | `Forma.Appearance.SetFeature` → `patch.facialHairStyle` | `FormaAssetId` | catalog asset ID | compatible cooked facial hair | authority_write | standalone, server | `prop-accept-CharacterAppearance-facialHairStyle`, `prop-reject-CharacterAppearance-facialHairStyle`
`CharacterAppearance.makeupOpacity` | `Forma.Appearance.SetFeature` → `patch.makeupOpacity` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-makeupOpacity`, `prop-reject-CharacterAppearance-makeupOpacity`
`CharacterAppearance.tattoo` | `Forma.Appearance.SetFeature` → `patch.tattoo` | `FormaAssetId` | catalog asset ID | approved tattoo mask asset | authority_write | standalone, server | `prop-accept-CharacterAppearance-tattoo`, `prop-reject-CharacterAppearance-tattoo`
`CharacterAppearance.facialExpression` | `Forma.Appearance.SetExpression` → `expression.preset` | `string` | preset name | cooked expression curve preset | overrideable | standalone, client | `prop-accept-CharacterAppearance-facialExpression`, `prop-reject-CharacterAppearance-facialExpression`
`CharacterAppearance.bodyProportions` | `Forma.Appearance.SetFeature` → `patch.bodyProportions` | `table<string,number>` | normalized | 1..64 cooked morph IDs, values [-1,1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-bodyProportions`, `prop-reject-CharacterAppearance-bodyProportions`
`CharacterAppearance.skinTexture` | `Forma.Appearance.SetFeature` → `patch.skinTexture` | `FormaAssetId` | asset ID | cooked compatible skinTexture in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-skinTexture`, `prop-reject-CharacterAppearance-skinTexture`
`CharacterAppearance.faceMorphs` | `Forma.Appearance.SetFeature` → `patch.faceMorphs` | `table<string,number>` | normalized | 1..64 cooked morph IDs, values [-1,1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-faceMorphs`, `prop-reject-CharacterAppearance-faceMorphs`
`CharacterAppearance.eyeShape` | `Forma.Appearance.SetFeature` → `patch.eyeShape` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-eyeShape`, `prop-reject-CharacterAppearance-eyeShape`
`CharacterAppearance.eyebrows` | `Forma.Appearance.SetFeature` → `patch.eyebrows` | `FormaAssetId` | asset ID | cooked compatible eyebrows in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-eyebrows`, `prop-reject-CharacterAppearance-eyebrows`
`CharacterAppearance.facialHairColor` | `Forma.Appearance.SetFeature` → `patch.facialHairColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-CharacterAppearance-facialHairColor`, `prop-reject-CharacterAppearance-facialHairColor`
`CharacterAppearance.makeup` | `Forma.Appearance.SetFeature` → `patch.makeup` | `FormaAssetId` | asset ID | cooked compatible makeup in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-makeup`, `prop-reject-CharacterAppearance-makeup`
`CharacterAppearance.scar` | `Forma.Appearance.SetFeature` → `patch.scar` | `FormaAssetId` | asset ID | cooked compatible scar in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-scar`, `prop-reject-CharacterAppearance-scar`
`CharacterAppearance.blemish` | `Forma.Appearance.SetFeature` → `patch.blemish` | `FormaAssetId` | asset ID | cooked compatible blemish in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-blemish`, `prop-reject-CharacterAppearance-blemish`
`CharacterAppearance.accessory` | `Forma.Appearance.SetFeature` → `patch.accessory` | `FormaAssetId` | asset ID | cooked compatible accessory in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-accessory`, `prop-reject-CharacterAppearance-accessory`
`CharacterAppearance.materialVariant` | `Forma.Appearance.SetFeature` → `patch.materialVariant` | `FormaAssetId` | asset ID | cooked compatible materialVariant in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-CharacterAppearance-materialVariant`, `prop-reject-CharacterAppearance-materialVariant`
`CharacterAppearance.weight` | `Forma.Appearance.SetExpression` → `expression.weight` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-CharacterAppearance-weight`, `prop-reject-CharacterAppearance-weight`
`CharacterAppearance.blendMs` | `Forma.Appearance.SetExpression` → `expression.blendMs` | `integer` | ms | [0, 10000] | read_write | standalone, client | `prop-accept-CharacterAppearance-blendMs`, `prop-reject-CharacterAppearance-blendMs`

## ClothingMaterial

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`ClothingMaterial.fabric` | `Forma.Clothing.SetMaterial` → `patch.fabric` | `FormaAssetId` | catalog asset ID | approved fabric preset | authority_write | standalone, server | `prop-accept-ClothingMaterial-fabric`, `prop-reject-ClothingMaterial-fabric`
`ClothingMaterial.primaryColor` | `Forma.Clothing.SetMaterial` → `patch.primaryColor` | `FormaColor` | RGBA [0,1] | channels in [0, 1] | authority_write | standalone, server | `prop-accept-ClothingMaterial-primaryColor`, `prop-reject-ClothingMaterial-primaryColor`
`ClothingMaterial.pattern` | `Forma.Clothing.SetMaterial` → `patch.pattern` | `FormaAssetId` | catalog asset ID | approved pattern texture | authority_write | standalone, server | `prop-accept-ClothingMaterial-pattern`, `prop-reject-ClothingMaterial-pattern`
`ClothingMaterial.logo` | `Forma.Clothing.SetMaterial` → `patch.logo` | `FormaAssetId` | catalog asset ID | operator-approved logo asset | authority_write | standalone, server | `prop-accept-ClothingMaterial-logo`, `prop-reject-ClothingMaterial-logo`
`ClothingMaterial.labelText` | `Forma.Clothing.SetMaterial` → `patch.labelText` | `string` | UTF-8 text | 0..32 printable characters | authority_write | standalone, server | `prop-accept-ClothingMaterial-labelText`, `prop-reject-ClothingMaterial-labelText`
`ClothingMaterial.wearLevel` | `Forma.Clothing.SetMaterial` → `patch.wearLevel` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-ClothingMaterial-wearLevel`, `prop-reject-ClothingMaterial-wearLevel`
`ClothingMaterial.dirtLevel` | `Forma.Clothing.SetMaterial` → `patch.dirtLevel` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-ClothingMaterial-dirtLevel`, `prop-reject-ClothingMaterial-dirtLevel`
`ClothingMaterial.slot` | `Forma.Clothing.SetMaterial` → `patch.slot` | `string` | UTF-8 bytes | 1..64, no control characters, approved slot | authority_write | standalone, server | `prop-accept-ClothingMaterial-slot`, `prop-reject-ClothingMaterial-slot`
`ClothingMaterial.material` | `Forma.Clothing.SetMaterial` → `patch.material` | `FormaAssetId` | asset ID | cooked compatible material in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-ClothingMaterial-material`, `prop-reject-ClothingMaterial-material`
`ClothingMaterial.secondaryColor` | `Forma.Clothing.SetMaterial` → `patch.secondaryColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-ClothingMaterial-secondaryColor`, `prop-reject-ClothingMaterial-secondaryColor`
`ClothingMaterial.accentColor` | `Forma.Clothing.SetMaterial` → `patch.accentColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-ClothingMaterial-accentColor`, `prop-reject-ClothingMaterial-accentColor`
`ClothingMaterial.physicsProfile` | `Forma.Clothing.SetMaterial` → `patch.physicsProfile` | `FormaAssetId` | asset ID | cooked compatible physicsProfile in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-ClothingMaterial-physicsProfile`, `prop-reject-ClothingMaterial-physicsProfile`
`ClothingMaterial.texture` | `Forma.Clothing.SetMaterial` → `patch.texture` | `FormaAssetId` | asset ID | cooked compatible texture in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-ClothingMaterial-texture`, `prop-reject-ClothingMaterial-texture`
`ClothingMaterial.decals` | `Forma.Clothing.SetMaterial` → `patch.decals` | `FormaDecal[]` | entries | 0..32 approved decals | authority_write | standalone, server | `prop-accept-ClothingMaterial-decals`, `prop-reject-ClothingMaterial-decals`

## DynamicLight

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`DynamicLight.intensity` | `Forma.Lighting.UpdateLight` → `light.intensity` | `number` | lumens/cd | [0, 100000] | overrideable | standalone, client | `prop-accept-DynamicLight-intensity`, `prop-reject-DynamicLight-intensity`
`DynamicLight.radius` | `Forma.Lighting.UpdateLight` → `light.radius` | `number` | metres | [0.1, 100] | overrideable | standalone, client | `prop-accept-DynamicLight-radius`, `prop-reject-DynamicLight-radius`
`DynamicLight.temperatureK` | `Forma.Lighting.UpdateLight` → `light.temperatureK` | `number` | Kelvin | [1700, 12000] | overrideable | standalone, client | `prop-accept-DynamicLight-temperatureK`, `prop-reject-DynamicLight-temperatureK`
`DynamicLight.castShadows` | `Forma.Lighting.UpdateLight` → `light.castShadows` | `boolean` | flag | true &#124; false | overrideable | standalone, client | `prop-accept-DynamicLight-castShadows`, `prop-reject-DynamicLight-castShadows`
`DynamicLight.kind` | `Forma.Lighting.UpdateLight` → `light.kind` | `FormaLightKind` | enum | point, spot, area | read_write | standalone, client | `prop-accept-DynamicLight-kind`, `prop-reject-DynamicLight-kind`
`DynamicLight.pose` | `Forma.Lighting.UpdateLight` → `light.pose` | `FormaTransform` | record | valid FormaTransform for this instance, matching the current generation | read_write | standalone, client | `prop-accept-DynamicLight-pose`, `prop-reject-DynamicLight-pose`
`DynamicLight.color` | `Forma.Lighting.UpdateLight` → `light.color` | `FormaColor` | linear RGBA | each channel in [0, 1] | read_write | standalone, client | `prop-accept-DynamicLight-color`, `prop-reject-DynamicLight-color`
`DynamicLight.coneAngleDeg` | `Forma.Lighting.UpdateLight` → `light.coneAngleDeg` | `number` | degrees | [0, 180] | read_write | standalone, client | `prop-accept-DynamicLight-coneAngleDeg`, `prop-reject-DynamicLight-coneAngleDeg`

## EffectsSpawnDecal

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`EffectsSpawnDecal.material` | `Forma.Effects.SpawnDecal` → `config.material` | `FormaAssetId` | asset ID | cooked compatible material in the signed fixture catalogue | read_write | standalone, client | `prop-accept-EffectsSpawnDecal-material`, `prop-reject-EffectsSpawnDecal-material`
`EffectsSpawnDecal.pose` | `Forma.Effects.SpawnDecal` → `config.pose` | `FormaTransform` | record | valid FormaTransform for this instance, matching the current generation | read_write | standalone, client | `prop-accept-EffectsSpawnDecal-pose`, `prop-reject-EffectsSpawnDecal-pose`
`EffectsSpawnDecal.size` | `Forma.Effects.SpawnDecal` → `config.size` | `FormaVector3` | m | finite components within 10000 m, sizes positive | read_write | standalone, client | `prop-accept-EffectsSpawnDecal-size`, `prop-reject-EffectsSpawnDecal-size`
`EffectsSpawnDecal.lifetimeMs` | `Forma.Effects.SpawnDecal` → `config.lifetimeMs` | `integer` | ms | [1, 600000] | read_write | standalone, client | `prop-accept-EffectsSpawnDecal-lifetimeMs`, `prop-reject-EffectsSpawnDecal-lifetimeMs`

## EntitiesConfigure

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`EntitiesConfigure.visible` | `Forma.Entities.Configure` → `patch.visible` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntitiesConfigure-visible`, `prop-reject-EntitiesConfigure-visible`
`EntitiesConfigure.collision` | `Forma.Entities.Configure` → `patch.collision` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntitiesConfigure-collision`, `prop-reject-EntitiesConfigure-collision`
`EntitiesConfigure.metadata` | `Forma.Entities.Configure` → `patch.metadata` | `FormaPayload` | bytes | portable non-cyclic payload up to 4096 bytes | authority_write | standalone, server | `prop-accept-EntitiesConfigure-metadata`, `prop-reject-EntitiesConfigure-metadata`

## EntitiesTeleport

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`EntitiesTeleport.alignToGround` | `Forma.Entities.Teleport` → `options.alignToGround` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntitiesTeleport-alignToGround`, `prop-reject-EntitiesTeleport-alignToGround`
`EntitiesTeleport.alignToSurface` | `Forma.Entities.Teleport` → `options.alignToSurface` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntitiesTeleport-alignToSurface`, `prop-reject-EntitiesTeleport-alignToSurface`
`EntitiesTeleport.preserveVelocity` | `Forma.Entities.Teleport` → `options.preserveVelocity` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntitiesTeleport-preserveVelocity`, `prop-reject-EntitiesTeleport-preserveVelocity`

## EntityRender

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`EntityRender.opacity` | `Forma.Entities.SetRenderProperties` → `patch.opacity` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-EntityRender-opacity`, `prop-reject-EntityRender-opacity`
`EntityRender.hidden` | `Forma.Entities.SetRenderProperties` → `patch.hidden` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EntityRender-hidden`, `prop-reject-EntityRender-hidden`
`EntityRender.gravity` | `Forma.Entities.SetRenderProperties` → `patch.gravity` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EntityRender-gravity`, `prop-reject-EntityRender-gravity`
`EntityRender.frozen` | `Forma.Entities.SetRenderProperties` → `patch.frozen` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EntityRender-frozen`, `prop-reject-EntityRender-frozen`
`EntityRender.damageable` | `Forma.Entities.SetRenderProperties` → `patch.damageable` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EntityRender-damageable`, `prop-reject-EntityRender-damageable`
`EntityRender.tickPolicy` | `Forma.Entities.SetRenderProperties` → `patch.tickPolicy` | `FormaTickPolicy` | enum | default &#124; always &#124; whenVisible &#124; never | authority_write | standalone, server | `prop-accept-EntityRender-tickPolicy`, `prop-reject-EntityRender-tickPolicy`
`EntityRender.drawDistance` | `Forma.Entities.SetRenderProperties` → `patch.drawDistance` | `number` | metres | [1, 2000] | authority_write | standalone, server | `prop-accept-EntityRender-drawDistance`, `prop-reject-EntityRender-drawDistance`
`EntityRender.castShadow` | `Forma.Entities.SetRenderProperties` → `patch.castShadow` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EntityRender-castShadow`, `prop-reject-EntityRender-castShadow`
`EntityRender.lodBias` | `Forma.Entities.SetRenderProperties` → `patch.lodBias` | `integer` | LOD offset | [-2, 4] | authority_write | standalone, server | `prop-accept-EntityRender-lodBias`, `prop-reject-EntityRender-lodBias`
`EntityRender.visible` | `Forma.Entities.SetRenderProperties` → `patch.visible` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntityRender-visible`, `prop-reject-EntityRender-visible`
`EntityRender.collision` | `Forma.Entities.SetRenderProperties` → `patch.collision` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntityRender-collision`, `prop-reject-EntityRender-collision`
`EntityRender.simulated` | `Forma.Entities.SetRenderProperties` → `patch.simulated` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-EntityRender-simulated`, `prop-reject-EntityRender-simulated`

## EnvironmentWeather

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`EnvironmentWeather.rain` | `Forma.Weather.Transition` → `state.rain` | `number` | intensity [0,1] | [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-rain`, `prop-reject-EnvironmentWeather-rain`
`EnvironmentWeather.snow` | `Forma.Weather.Transition` → `state.snow` | `number` | intensity [0,1] | [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-snow`, `prop-reject-EnvironmentWeather-snow`
`EnvironmentWeather.fog` | `Forma.Weather.Transition` → `state.fog` | `number` | density [0,1] | [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-fog`, `prop-reject-EnvironmentWeather-fog`
`EnvironmentWeather.cloudCoverage` | `Forma.Environment.SetSky` → `sky.cloudCoverage` | `number` | fraction [0,1] | [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-cloudCoverage`, `prop-reject-EnvironmentWeather-cloudCoverage`
`EnvironmentWeather.visibilityMetres` | `Forma.Environment.SetSky` → `sky.visibilityMetres` | `number` | metres | [10, 50000] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-visibilityMetres`, `prop-reject-EnvironmentWeather-visibilityMetres`
`EnvironmentWeather.timeFrozen` | `Forma.Environment.SetCalendar` → `calendar.frozen` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-EnvironmentWeather-timeFrozen`, `prop-reject-EnvironmentWeather-timeFrozen`
`EnvironmentWeather.profile` | `Forma.Weather.Transition` → `state.profile` | `FormaAssetId` | asset ID | cooked compatible profile in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-EnvironmentWeather-profile`, `prop-reject-EnvironmentWeather-profile`
`EnvironmentWeather.wind` | `Forma.Weather.Transition` → `state.wind` | `FormaVector3` | m | finite components within 10000 m, sizes positive | authority_write | standalone, server | `prop-accept-EnvironmentWeather-wind`, `prop-reject-EnvironmentWeather-wind`
`EnvironmentWeather.year` | `Forma.Environment.SetCalendar` → `calendar.year` | `integer` | year | [1, 9999] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-year`, `prop-reject-EnvironmentWeather-year`
`EnvironmentWeather.month` | `Forma.Environment.SetCalendar` → `calendar.month` | `integer` | month | [1, 12] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-month`, `prop-reject-EnvironmentWeather-month`
`EnvironmentWeather.day` | `Forma.Environment.SetCalendar` → `calendar.day` | `integer` | day | [1, 31] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-day`, `prop-reject-EnvironmentWeather-day`
`EnvironmentWeather.hour` | `Forma.Environment.SetCalendar` → `calendar.hour` | `number` | hours | [0, 24] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-hour`, `prop-reject-EnvironmentWeather-hour`
`EnvironmentWeather.timeScale` | `Forma.Environment.SetCalendar` → `calendar.timeScale` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-timeScale`, `prop-reject-EnvironmentWeather-timeScale`
`EnvironmentWeather.atmosphericDensity` | `Forma.Environment.SetSky` → `sky.atmosphericDensity` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-atmosphericDensity`, `prop-reject-EnvironmentWeather-atmosphericDensity`
`EnvironmentWeather.skyTint` | `Forma.Environment.SetSky` → `sky.skyTint` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-skyTint`, `prop-reject-EnvironmentWeather-skyTint`
`EnvironmentWeather.temperatureC` | `Forma.Weather.Transition` → `state.temperatureC` | `number` | °C | [-100, 100] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-temperatureC`, `prop-reject-EnvironmentWeather-temperatureC`
`EnvironmentWeather.wetness` | `Forma.Weather.Transition` → `state.wetness` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-wetness`, `prop-reject-EnvironmentWeather-wetness`
`EnvironmentWeather.snowDepthMetres` | `Forma.Weather.Transition` → `state.snowDepthMetres` | `number` | m | [0, 10] | authority_write | standalone, server | `prop-accept-EnvironmentWeather-snowDepthMetres`, `prop-reject-EnvironmentWeather-snowDepthMetres`
`EnvironmentWeather.thunder` | `Forma.Weather.Transition` → `state.thunder` | `FormaAssetId` | asset ID | cooked compatible thunder in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-EnvironmentWeather-thunder`, `prop-reject-EnvironmentWeather-thunder`
`EnvironmentWeather.ambientLoop` | `Forma.Weather.Transition` → `state.ambientLoop` | `FormaAssetId` | asset ID | cooked compatible ambientLoop in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-EnvironmentWeather-ambientLoop`, `prop-reject-EnvironmentWeather-ambientLoop`

## HUDRegisterElement

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`HUDRegisterElement.id` | `Forma.HUD.RegisterElement` → `config.id` | `string` | UTF-8 bytes | 1..64, no control characters, approved id | read_write | standalone, client | `prop-accept-HUDRegisterElement-id`, `prop-reject-HUDRegisterElement-id`
`HUDRegisterElement.anchor` | `Forma.HUD.RegisterElement` → `config.anchor` | `FormaAnchor` | enum | topLeft, topCenter, topRight, middleLeft, center, middleRight, bottomLeft, bottomCenter, bottomRight | read_write | standalone, client | `prop-accept-HUDRegisterElement-anchor`, `prop-reject-HUDRegisterElement-anchor`
`HUDRegisterElement.offset` | `Forma.HUD.RegisterElement` → `config.offset` | `FormaVector2` | viewport fraction | components [0,1] | read_write | standalone, client | `prop-accept-HUDRegisterElement-offset`, `prop-reject-HUDRegisterElement-offset`
`HUDRegisterElement.size` | `Forma.HUD.RegisterElement` → `config.size` | `FormaVector2` | viewport fraction | components [0,1] | read_write | standalone, client | `prop-accept-HUDRegisterElement-size`, `prop-reject-HUDRegisterElement-size`
`HUDRegisterElement.layer` | `Forma.HUD.RegisterElement` → `config.layer` | `integer` | index | [-100, 100] | read_write | standalone, client | `prop-accept-HUDRegisterElement-layer`, `prop-reject-HUDRegisterElement-layer`
`HUDRegisterElement.scale` | `Forma.HUD.RegisterElement` → `config.scale` | `number` | ratio | [0.1, 10] | read_write | standalone, client | `prop-accept-HUDRegisterElement-scale`, `prop-reject-HUDRegisterElement-scale`
`HUDRegisterElement.safeArea` | `Forma.HUD.RegisterElement` → `config.safeArea` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-HUDRegisterElement-safeArea`, `prop-reject-HUDRegisterElement-safeArea`
`HUDRegisterElement.visible` | `Forma.HUD.RegisterElement` → `config.visible` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-HUDRegisterElement-visible`, `prop-reject-HUDRegisterElement-visible`
`HUDRegisterElement.opacity` | `Forma.HUD.RegisterElement` → `config.opacity` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-HUDRegisterElement-opacity`, `prop-reject-HUDRegisterElement-opacity`

## HUDUpdateElement

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`HUDUpdateElement.id` | `Forma.HUD.UpdateElement` → `config.id` | `string` | UTF-8 bytes | 1..64, no control characters, approved id | read_write | standalone, client | `prop-accept-HUDUpdateElement-id`, `prop-reject-HUDUpdateElement-id`
`HUDUpdateElement.anchor` | `Forma.HUD.UpdateElement` → `config.anchor` | `FormaAnchor` | enum | topLeft, topCenter, topRight, middleLeft, center, middleRight, bottomLeft, bottomCenter, bottomRight | read_write | standalone, client | `prop-accept-HUDUpdateElement-anchor`, `prop-reject-HUDUpdateElement-anchor`
`HUDUpdateElement.offset` | `Forma.HUD.UpdateElement` → `config.offset` | `FormaVector2` | viewport fraction | components [0,1] | read_write | standalone, client | `prop-accept-HUDUpdateElement-offset`, `prop-reject-HUDUpdateElement-offset`
`HUDUpdateElement.size` | `Forma.HUD.UpdateElement` → `config.size` | `FormaVector2` | viewport fraction | components [0,1] | read_write | standalone, client | `prop-accept-HUDUpdateElement-size`, `prop-reject-HUDUpdateElement-size`
`HUDUpdateElement.layer` | `Forma.HUD.UpdateElement` → `config.layer` | `integer` | index | [-100, 100] | read_write | standalone, client | `prop-accept-HUDUpdateElement-layer`, `prop-reject-HUDUpdateElement-layer`
`HUDUpdateElement.scale` | `Forma.HUD.UpdateElement` → `config.scale` | `number` | ratio | [0.1, 10] | read_write | standalone, client | `prop-accept-HUDUpdateElement-scale`, `prop-reject-HUDUpdateElement-scale`
`HUDUpdateElement.safeArea` | `Forma.HUD.UpdateElement` → `config.safeArea` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-HUDUpdateElement-safeArea`, `prop-reject-HUDUpdateElement-safeArea`
`HUDUpdateElement.visible` | `Forma.HUD.UpdateElement` → `config.visible` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-HUDUpdateElement-visible`, `prop-reject-HUDUpdateElement-visible`
`HUDUpdateElement.opacity` | `Forma.HUD.UpdateElement` → `config.opacity` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-HUDUpdateElement-opacity`, `prop-reject-HUDUpdateElement-opacity`

## IKSetHeadTracking

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`IKSetHeadTracking.target` | `Forma.IK.SetHeadTracking` → `config.target` | `FormaVector3` | m | finite components within 10000 m, sizes positive | read_write | standalone, client | `prop-accept-IKSetHeadTracking-target`, `prop-reject-IKSetHeadTracking-target`
`IKSetHeadTracking.weight` | `Forma.IK.SetHeadTracking` → `config.weight` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-IKSetHeadTracking-weight`, `prop-reject-IKSetHeadTracking-weight`
`IKSetHeadTracking.maxAngleDeg` | `Forma.IK.SetHeadTracking` → `config.maxAngleDeg` | `number` | degrees | [0, 180] | read_write | standalone, client | `prop-accept-IKSetHeadTracking-maxAngleDeg`, `prop-reject-IKSetHeadTracking-maxAngleDeg`

## InstancesConfigure

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InstancesConfigure.visible` | `Forma.Instances.Configure` → `config.visible` | `boolean` | flag | true or false | authority_write | server | `prop-accept-InstancesConfigure-visible`, `prop-reject-InstancesConfigure-visible`
`InstancesConfigure.populationEnabled` | `Forma.Instances.Configure` → `config.populationEnabled` | `boolean` | flag | true or false | authority_write | server | `prop-accept-InstancesConfigure-populationEnabled`, `prop-reject-InstancesConfigure-populationEnabled`
`InstancesConfigure.weather` | `Forma.Instances.Configure` → `config.weather` | `FormaWeatherState` | record | valid FormaWeatherState for this instance, matching the current generation | authority_write | server | `prop-accept-InstancesConfigure-weather`, `prop-reject-InstancesConfigure-weather`
`InstancesConfigure.clock` | `Forma.Instances.Configure` → `config.clock` | `FormaWorldClock` | record | valid FormaWorldClock for this instance, matching the current generation | authority_write | server | `prop-accept-InstancesConfigure-clock`, `prop-reject-InstancesConfigure-clock`
`InstancesConfigure.requiredPermission` | `Forma.Instances.Configure` → `config.requiredPermission` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredPermission | authority_write | server | `prop-accept-InstancesConfigure-requiredPermission`, `prop-reject-InstancesConfigure-requiredPermission`

## InteractionsRegisterByModel

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsRegisterByModel.label` | `Forma.Interactions.RegisterByModel` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-label`, `prop-reject-InteractionsRegisterByModel-label`
`InteractionsRegisterByModel.icon` | `Forma.Interactions.RegisterByModel` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-icon`, `prop-reject-InteractionsRegisterByModel-icon`
`InteractionsRegisterByModel.holdMs` | `Forma.Interactions.RegisterByModel` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-holdMs`, `prop-reject-InteractionsRegisterByModel-holdMs`
`InteractionsRegisterByModel.radius` | `Forma.Interactions.RegisterByModel` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-radius`, `prop-reject-InteractionsRegisterByModel-radius`
`InteractionsRegisterByModel.slots` | `Forma.Interactions.RegisterByModel` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-slots`, `prop-reject-InteractionsRegisterByModel-slots`
`InteractionsRegisterByModel.defaultAction` | `Forma.Interactions.RegisterByModel` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-defaultAction`, `prop-reject-InteractionsRegisterByModel-defaultAction`
`InteractionsRegisterByModel.lineOfSight` | `Forma.Interactions.RegisterByModel` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-lineOfSight`, `prop-reject-InteractionsRegisterByModel-lineOfSight`
`InteractionsRegisterByModel.participants` | `Forma.Interactions.RegisterByModel` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-participants`, `prop-reject-InteractionsRegisterByModel-participants`
`InteractionsRegisterByModel.inputAction` | `Forma.Interactions.RegisterByModel` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-inputAction`, `prop-reject-InteractionsRegisterByModel-inputAction`
`InteractionsRegisterByModel.priority` | `Forma.Interactions.RegisterByModel` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-priority`, `prop-reject-InteractionsRegisterByModel-priority`
`InteractionsRegisterByModel.requiredRole` | `Forma.Interactions.RegisterByModel` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-requiredRole`, `prop-reject-InteractionsRegisterByModel-requiredRole`
`InteractionsRegisterByModel.requiredState` | `Forma.Interactions.RegisterByModel` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-requiredState`, `prop-reject-InteractionsRegisterByModel-requiredState`
`InteractionsRegisterByModel.socket` | `Forma.Interactions.RegisterByModel` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-socket`, `prop-reject-InteractionsRegisterByModel-socket`
`InteractionsRegisterByModel.progressLabel` | `Forma.Interactions.RegisterByModel` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsRegisterByModel-progressLabel`, `prop-reject-InteractionsRegisterByModel-progressLabel`

## InteractionsRegisterByTag

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsRegisterByTag.label` | `Forma.Interactions.RegisterByTag` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-label`, `prop-reject-InteractionsRegisterByTag-label`
`InteractionsRegisterByTag.icon` | `Forma.Interactions.RegisterByTag` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-icon`, `prop-reject-InteractionsRegisterByTag-icon`
`InteractionsRegisterByTag.holdMs` | `Forma.Interactions.RegisterByTag` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-holdMs`, `prop-reject-InteractionsRegisterByTag-holdMs`
`InteractionsRegisterByTag.radius` | `Forma.Interactions.RegisterByTag` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-radius`, `prop-reject-InteractionsRegisterByTag-radius`
`InteractionsRegisterByTag.slots` | `Forma.Interactions.RegisterByTag` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-slots`, `prop-reject-InteractionsRegisterByTag-slots`
`InteractionsRegisterByTag.defaultAction` | `Forma.Interactions.RegisterByTag` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-defaultAction`, `prop-reject-InteractionsRegisterByTag-defaultAction`
`InteractionsRegisterByTag.lineOfSight` | `Forma.Interactions.RegisterByTag` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-lineOfSight`, `prop-reject-InteractionsRegisterByTag-lineOfSight`
`InteractionsRegisterByTag.participants` | `Forma.Interactions.RegisterByTag` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-participants`, `prop-reject-InteractionsRegisterByTag-participants`
`InteractionsRegisterByTag.inputAction` | `Forma.Interactions.RegisterByTag` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-inputAction`, `prop-reject-InteractionsRegisterByTag-inputAction`
`InteractionsRegisterByTag.priority` | `Forma.Interactions.RegisterByTag` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-priority`, `prop-reject-InteractionsRegisterByTag-priority`
`InteractionsRegisterByTag.requiredRole` | `Forma.Interactions.RegisterByTag` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-requiredRole`, `prop-reject-InteractionsRegisterByTag-requiredRole`
`InteractionsRegisterByTag.requiredState` | `Forma.Interactions.RegisterByTag` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-requiredState`, `prop-reject-InteractionsRegisterByTag-requiredState`
`InteractionsRegisterByTag.socket` | `Forma.Interactions.RegisterByTag` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-socket`, `prop-reject-InteractionsRegisterByTag-socket`
`InteractionsRegisterByTag.progressLabel` | `Forma.Interactions.RegisterByTag` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsRegisterByTag-progressLabel`, `prop-reject-InteractionsRegisterByTag-progressLabel`

## InteractionsRegisterProfile

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsRegisterProfile.label` | `Forma.Interactions.RegisterProfile` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-label`, `prop-reject-InteractionsRegisterProfile-label`
`InteractionsRegisterProfile.icon` | `Forma.Interactions.RegisterProfile` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-icon`, `prop-reject-InteractionsRegisterProfile-icon`
`InteractionsRegisterProfile.holdMs` | `Forma.Interactions.RegisterProfile` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-holdMs`, `prop-reject-InteractionsRegisterProfile-holdMs`
`InteractionsRegisterProfile.radius` | `Forma.Interactions.RegisterProfile` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-radius`, `prop-reject-InteractionsRegisterProfile-radius`
`InteractionsRegisterProfile.slots` | `Forma.Interactions.RegisterProfile` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-slots`, `prop-reject-InteractionsRegisterProfile-slots`
`InteractionsRegisterProfile.defaultAction` | `Forma.Interactions.RegisterProfile` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-defaultAction`, `prop-reject-InteractionsRegisterProfile-defaultAction`
`InteractionsRegisterProfile.lineOfSight` | `Forma.Interactions.RegisterProfile` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-lineOfSight`, `prop-reject-InteractionsRegisterProfile-lineOfSight`
`InteractionsRegisterProfile.participants` | `Forma.Interactions.RegisterProfile` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-participants`, `prop-reject-InteractionsRegisterProfile-participants`
`InteractionsRegisterProfile.inputAction` | `Forma.Interactions.RegisterProfile` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-inputAction`, `prop-reject-InteractionsRegisterProfile-inputAction`
`InteractionsRegisterProfile.priority` | `Forma.Interactions.RegisterProfile` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-priority`, `prop-reject-InteractionsRegisterProfile-priority`
`InteractionsRegisterProfile.requiredRole` | `Forma.Interactions.RegisterProfile` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-requiredRole`, `prop-reject-InteractionsRegisterProfile-requiredRole`
`InteractionsRegisterProfile.requiredState` | `Forma.Interactions.RegisterProfile` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-requiredState`, `prop-reject-InteractionsRegisterProfile-requiredState`
`InteractionsRegisterProfile.socket` | `Forma.Interactions.RegisterProfile` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-socket`, `prop-reject-InteractionsRegisterProfile-socket`
`InteractionsRegisterProfile.progressLabel` | `Forma.Interactions.RegisterProfile` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsRegisterProfile-progressLabel`, `prop-reject-InteractionsRegisterProfile-progressLabel`

## InteractionsRegisterWorld

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsRegisterWorld.label` | `Forma.Interactions.RegisterWorld` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-label`, `prop-reject-InteractionsRegisterWorld-label`
`InteractionsRegisterWorld.icon` | `Forma.Interactions.RegisterWorld` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-icon`, `prop-reject-InteractionsRegisterWorld-icon`
`InteractionsRegisterWorld.holdMs` | `Forma.Interactions.RegisterWorld` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-holdMs`, `prop-reject-InteractionsRegisterWorld-holdMs`
`InteractionsRegisterWorld.radius` | `Forma.Interactions.RegisterWorld` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-radius`, `prop-reject-InteractionsRegisterWorld-radius`
`InteractionsRegisterWorld.slots` | `Forma.Interactions.RegisterWorld` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-slots`, `prop-reject-InteractionsRegisterWorld-slots`
`InteractionsRegisterWorld.defaultAction` | `Forma.Interactions.RegisterWorld` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-defaultAction`, `prop-reject-InteractionsRegisterWorld-defaultAction`
`InteractionsRegisterWorld.lineOfSight` | `Forma.Interactions.RegisterWorld` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-lineOfSight`, `prop-reject-InteractionsRegisterWorld-lineOfSight`
`InteractionsRegisterWorld.participants` | `Forma.Interactions.RegisterWorld` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-participants`, `prop-reject-InteractionsRegisterWorld-participants`
`InteractionsRegisterWorld.inputAction` | `Forma.Interactions.RegisterWorld` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-inputAction`, `prop-reject-InteractionsRegisterWorld-inputAction`
`InteractionsRegisterWorld.priority` | `Forma.Interactions.RegisterWorld` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-priority`, `prop-reject-InteractionsRegisterWorld-priority`
`InteractionsRegisterWorld.requiredRole` | `Forma.Interactions.RegisterWorld` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-requiredRole`, `prop-reject-InteractionsRegisterWorld-requiredRole`
`InteractionsRegisterWorld.requiredState` | `Forma.Interactions.RegisterWorld` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-requiredState`, `prop-reject-InteractionsRegisterWorld-requiredState`
`InteractionsRegisterWorld.socket` | `Forma.Interactions.RegisterWorld` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-socket`, `prop-reject-InteractionsRegisterWorld-socket`
`InteractionsRegisterWorld.progressLabel` | `Forma.Interactions.RegisterWorld` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsRegisterWorld-progressLabel`, `prop-reject-InteractionsRegisterWorld-progressLabel`

## InteractionsRegisterZone

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsRegisterZone.label` | `Forma.Interactions.RegisterZone` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-label`, `prop-reject-InteractionsRegisterZone-label`
`InteractionsRegisterZone.icon` | `Forma.Interactions.RegisterZone` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-icon`, `prop-reject-InteractionsRegisterZone-icon`
`InteractionsRegisterZone.holdMs` | `Forma.Interactions.RegisterZone` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-holdMs`, `prop-reject-InteractionsRegisterZone-holdMs`
`InteractionsRegisterZone.radius` | `Forma.Interactions.RegisterZone` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-radius`, `prop-reject-InteractionsRegisterZone-radius`
`InteractionsRegisterZone.slots` | `Forma.Interactions.RegisterZone` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-slots`, `prop-reject-InteractionsRegisterZone-slots`
`InteractionsRegisterZone.defaultAction` | `Forma.Interactions.RegisterZone` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-defaultAction`, `prop-reject-InteractionsRegisterZone-defaultAction`
`InteractionsRegisterZone.lineOfSight` | `Forma.Interactions.RegisterZone` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-lineOfSight`, `prop-reject-InteractionsRegisterZone-lineOfSight`
`InteractionsRegisterZone.participants` | `Forma.Interactions.RegisterZone` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-participants`, `prop-reject-InteractionsRegisterZone-participants`
`InteractionsRegisterZone.inputAction` | `Forma.Interactions.RegisterZone` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-inputAction`, `prop-reject-InteractionsRegisterZone-inputAction`
`InteractionsRegisterZone.priority` | `Forma.Interactions.RegisterZone` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-priority`, `prop-reject-InteractionsRegisterZone-priority`
`InteractionsRegisterZone.requiredRole` | `Forma.Interactions.RegisterZone` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-requiredRole`, `prop-reject-InteractionsRegisterZone-requiredRole`
`InteractionsRegisterZone.requiredState` | `Forma.Interactions.RegisterZone` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-requiredState`, `prop-reject-InteractionsRegisterZone-requiredState`
`InteractionsRegisterZone.socket` | `Forma.Interactions.RegisterZone` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-socket`, `prop-reject-InteractionsRegisterZone-socket`
`InteractionsRegisterZone.progressLabel` | `Forma.Interactions.RegisterZone` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsRegisterZone-progressLabel`, `prop-reject-InteractionsRegisterZone-progressLabel`

## InteractionsUpdateOptions

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteractionsUpdateOptions.label` | `Forma.Interactions.UpdateOptions` → `options.label` | `string` | UTF-8 bytes | 1..64, no control characters, approved label | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-label`, `prop-reject-InteractionsUpdateOptions-label`
`InteractionsUpdateOptions.icon` | `Forma.Interactions.UpdateOptions` → `options.icon` | `FormaAssetId` | asset ID | cooked compatible icon in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-icon`, `prop-reject-InteractionsUpdateOptions-icon`
`InteractionsUpdateOptions.holdMs` | `Forma.Interactions.UpdateOptions` → `options.holdMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-holdMs`, `prop-reject-InteractionsUpdateOptions-holdMs`
`InteractionsUpdateOptions.radius` | `Forma.Interactions.UpdateOptions` → `options.radius` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-radius`, `prop-reject-InteractionsUpdateOptions-radius`
`InteractionsUpdateOptions.slots` | `Forma.Interactions.UpdateOptions` → `options.slots` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-slots`, `prop-reject-InteractionsUpdateOptions-slots`
`InteractionsUpdateOptions.defaultAction` | `Forma.Interactions.UpdateOptions` → `options.defaultAction` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-defaultAction`, `prop-reject-InteractionsUpdateOptions-defaultAction`
`InteractionsUpdateOptions.lineOfSight` | `Forma.Interactions.UpdateOptions` → `options.lineOfSight` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-lineOfSight`, `prop-reject-InteractionsUpdateOptions-lineOfSight`
`InteractionsUpdateOptions.participants` | `Forma.Interactions.UpdateOptions` → `options.participants` | `integer` | count | [1, 8] | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-participants`, `prop-reject-InteractionsUpdateOptions-participants`
`InteractionsUpdateOptions.inputAction` | `Forma.Interactions.UpdateOptions` → `options.inputAction` | `string` | UTF-8 bytes | 1..64, no control characters, approved inputAction | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-inputAction`, `prop-reject-InteractionsUpdateOptions-inputAction`
`InteractionsUpdateOptions.priority` | `Forma.Interactions.UpdateOptions` → `options.priority` | `integer` | priority | [-100, 100] | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-priority`, `prop-reject-InteractionsUpdateOptions-priority`
`InteractionsUpdateOptions.requiredRole` | `Forma.Interactions.UpdateOptions` → `options.requiredRole` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredRole | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-requiredRole`, `prop-reject-InteractionsUpdateOptions-requiredRole`
`InteractionsUpdateOptions.requiredState` | `Forma.Interactions.UpdateOptions` → `options.requiredState` | `string` | UTF-8 bytes | 1..64, no control characters, approved requiredState | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-requiredState`, `prop-reject-InteractionsUpdateOptions-requiredState`
`InteractionsUpdateOptions.socket` | `Forma.Interactions.UpdateOptions` → `options.socket` | `string` | UTF-8 bytes | 1..64, no control characters, approved socket | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-socket`, `prop-reject-InteractionsUpdateOptions-socket`
`InteractionsUpdateOptions.progressLabel` | `Forma.Interactions.UpdateOptions` → `options.progressLabel` | `string` | UTF-8 bytes | 1..64, no control characters, approved progressLabel | authority_write | standalone, server | `prop-accept-InteractionsUpdateOptions-progressLabel`, `prop-reject-InteractionsUpdateOptions-progressLabel`

## InteriorsConfigure

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`InteriorsConfigure.interior` | `Forma.Interiors.Configure` → `config.interior` | `string` | UTF-8 bytes | 1..64, no control characters, approved interior | authority_write | standalone, server | `prop-accept-InteriorsConfigure-interior`, `prop-reject-InteriorsConfigure-interior`
`InteriorsConfigure.enabled` | `Forma.Interiors.Configure` → `config.enabled` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-InteriorsConfigure-enabled`, `prop-reject-InteriorsConfigure-enabled`
`InteriorsConfigure.variant` | `Forma.Interiors.Configure` → `config.variant` | `string` | UTF-8 bytes | 1..64, no control characters, approved variant | authority_write | standalone, server | `prop-accept-InteriorsConfigure-variant`, `prop-reject-InteriorsConfigure-variant`

## MapUIConfigureMinimap

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`MapUIConfigureMinimap.visible` | `Forma.MapUI.ConfigureMinimap` → `config.visible` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-MapUIConfigureMinimap-visible`, `prop-reject-MapUIConfigureMinimap-visible`
`MapUIConfigureMinimap.zoom` | `Forma.MapUI.ConfigureMinimap` → `config.zoom` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-MapUIConfigureMinimap-zoom`, `prop-reject-MapUIConfigureMinimap-zoom`
`MapUIConfigureMinimap.rotateWithCamera` | `Forma.MapUI.ConfigureMinimap` → `config.rotateWithCamera` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-MapUIConfigureMinimap-rotateWithCamera`, `prop-reject-MapUIConfigureMinimap-rotateWithCamera`
`MapUIConfigureMinimap.overlayImage` | `Forma.MapUI.ConfigureMinimap` → `config.overlayImage` | `FormaAssetId` | asset ID | cooked compatible overlayImage in the signed fixture catalogue | read_write | standalone, client | `prop-accept-MapUIConfigureMinimap-overlayImage`, `prop-reject-MapUIConfigureMinimap-overlayImage`

## MediaControl

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`MediaControl.paused` | `Forma.Media.Control` → `patch.paused` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-MediaControl-paused`, `prop-reject-MediaControl-paused`
`MediaControl.seconds` | `Forma.Media.Control` → `patch.seconds` | `number` | s | [0, 86400] | read_write | standalone, client | `prop-accept-MediaControl-seconds`, `prop-reject-MediaControl-seconds`
`MediaControl.gain` | `Forma.Media.Control` → `patch.gain` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-MediaControl-gain`, `prop-reject-MediaControl-gain`
`MediaControl.loop` | `Forma.Media.Control` → `patch.loop` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-MediaControl-loop`, `prop-reject-MediaControl-loop`

## Movement

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`Movement.walkSpeed` | `Forma.Movement.ApplyProfile` → `profile.walk` | `number` | m/s | [0.5, 10] and <= run | authority_write | standalone, server | `prop-accept-Movement-walkSpeed`, `prop-reject-Movement-walkSpeed`
`Movement.jogSpeed` | `Forma.Movement.ApplyProfile` → `profile.jog` | `number` | m/s | [walk, run] | authority_write | standalone, server | `prop-accept-Movement-jogSpeed`, `prop-reject-Movement-jogSpeed`
`Movement.runSpeed` | `Forma.Movement.ApplyProfile` → `profile.run` | `number` | m/s | [walk, sprint] | authority_write | standalone, server | `prop-accept-Movement-runSpeed`, `prop-reject-Movement-runSpeed`
`Movement.sprintSpeed` | `Forma.Movement.ApplyProfile` → `profile.sprint` | `number` | m/s | [run, 25] | authority_write | standalone, server | `prop-accept-Movement-sprintSpeed`, `prop-reject-Movement-sprintSpeed`
`Movement.acceleration` | `Forma.Movement.ApplyProfile` → `profile.acceleration` | `number` | m/s^2 | [1, 60] | authority_write | standalone, server | `prop-accept-Movement-acceleration`, `prop-reject-Movement-acceleration`
`Movement.braking` | `Forma.Movement.ApplyProfile` → `profile.braking` | `number` | m/s^2 | [1, 80] | authority_write | standalone, server | `prop-accept-Movement-braking`, `prop-reject-Movement-braking`
`Movement.groundFriction` | `Forma.Movement.ApplyProfile` → `profile.friction` | `number` | coefficient | [0, 20] | authority_write | standalone, server | `prop-accept-Movement-groundFriction`, `prop-reject-Movement-groundFriction`
`Movement.airControl` | `Forma.Movement.ApplyProfile` → `profile.airControl` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-Movement-airControl`, `prop-reject-Movement-airControl`
`Movement.gravityScale` | `Forma.Movement.ApplyProfile` → `profile.gravityScale` | `number` | multiplier | [0, 4] | authority_write | standalone, server | `prop-accept-Movement-gravityScale`, `prop-reject-Movement-gravityScale`
`Movement.jumpSpeed` | `Forma.Movement.ApplyProfile` → `profile.jumpSpeed` | `number` | m/s | [0, 20] | authority_write | standalone, server | `prop-accept-Movement-jumpSpeed`, `prop-reject-Movement-jumpSpeed`
`Movement.maxJumps` | `Forma.Movement.ApplyProfile` → `profile.maxJumps` | `integer` | count | [0, 5] | authority_write | standalone, server | `prop-accept-Movement-maxJumps`, `prop-reject-Movement-maxJumps`
`Movement.stepHeight` | `Forma.Movement.ApplyProfile` → `profile.stepHeight` | `number` | metres | [0.05, 1.2] | authority_write | standalone, server | `prop-accept-Movement-stepHeight`, `prop-reject-Movement-stepHeight`
`Movement.slopeDegrees` | `Forma.Movement.ApplyProfile` → `profile.slopeDegrees` | `number` | degrees | [0, 89] | authority_write | standalone, server | `prop-accept-Movement-slopeDegrees`, `prop-reject-Movement-slopeDegrees`
`Movement.capsuleRadius` | `Forma.Movement.ApplyProfile` → `profile.capsuleRadius` | `number` | metres | [0.15, 2.0] | authority_write | standalone, server | `prop-accept-Movement-capsuleRadius`, `prop-reject-Movement-capsuleRadius`
`Movement.staminaCostScale` | `Forma.Movement.ApplyProfile` → `profile.staminaCostScale` | `number` | multiplier | [0, 5] | authority_write | standalone, server | `prop-accept-Movement-staminaCostScale`, `prop-reject-Movement-staminaCostScale`
`Movement.mode` | `Forma.Movement.ApplyProfile` → `profile.mode` | `FormaMovementMode` | enum | walk, swim, fly, locked, sprint, crouch, prone, slide, climb, mantle, vault, crawl, zeroGravity, custom, jog, run, jump, doubleJump, fall, land, dive, parkour, wallRun, wallJump, hover, glide | authority_write | standalone, server | `prop-accept-Movement-mode`, `prop-reject-Movement-mode`
`Movement.facing` | `Forma.Movement.ApplyProfile` → `profile.facing` | `FormaFacing` | enum | velocity, input, fixed | authority_write | standalone, server | `prop-accept-Movement-facing`, `prop-reject-Movement-facing`
`Movement.custom` | `Forma.Movement.ApplyProfile` → `profile.custom` | `FormaAssetId` | asset ID | cooked compatible custom in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-Movement-custom`, `prop-reject-Movement-custom`
`Movement.deceleration` | `Forma.Movement.ApplyProfile` → `profile.deceleration` | `number` | m/s² | [0, 100] | authority_write | standalone, server | `prop-accept-Movement-deceleration`, `prop-reject-Movement-deceleration`
`Movement.jumpHoldMs` | `Forma.Movement.ApplyProfile` → `profile.jumpHoldMs` | `integer` | ms | [0, 10000] | authority_write | standalone, server | `prop-accept-Movement-jumpHoldMs`, `prop-reject-Movement-jumpHoldMs`
`Movement.rotationRateDeg` | `Forma.Movement.ApplyProfile` → `profile.rotationRateDeg` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-Movement-rotationRateDeg`, `prop-reject-Movement-rotationRateDeg`
`Movement.turnSpeedDeg` | `Forma.Movement.ApplyProfile` → `profile.turnSpeedDeg` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-Movement-turnSpeedDeg`, `prop-reject-Movement-turnSpeedDeg`
`Movement.capsuleHalfHeight` | `Forma.Movement.ApplyProfile` → `profile.capsuleHalfHeight` | `number` | m | [0, 5] | authority_write | standalone, server | `prop-accept-Movement-capsuleHalfHeight`, `prop-reject-Movement-capsuleHalfHeight`
`Movement.groundClearance` | `Forma.Movement.ApplyProfile` → `profile.groundClearance` | `number` | m | [0, 5] | authority_write | standalone, server | `prop-accept-Movement-groundClearance`, `prop-reject-Movement-groundClearance`
`Movement.surfaceFrictionScale` | `Forma.Movement.ApplyProfile` → `profile.surfaceFrictionScale` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-Movement-surfaceFrictionScale`, `prop-reject-Movement-surfaceFrictionScale`

## NavigationFindPath

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`NavigationFindPath.profile` | `Forma.Navigation.FindPath` → `options.profile` | `FormaAssetId` | asset ID | cooked compatible profile in the signed fixture catalogue | read_write | standalone, client, server | `prop-accept-NavigationFindPath-profile`, `prop-reject-NavigationFindPath-profile`
`NavigationFindPath.radius` | `Forma.Navigation.FindPath` → `options.radius` | `number` | m | [0.01, 10000] | read_write | standalone, client, server | `prop-accept-NavigationFindPath-radius`, `prop-reject-NavigationFindPath-radius`
`NavigationFindPath.avoid` | `Forma.Navigation.FindPath` → `options.avoid` | `FormaAssetId[]` | entries | 0..16 approved assets | read_write | standalone, client, server | `prop-accept-NavigationFindPath-avoid`, `prop-reject-NavigationFindPath-avoid`

## PhysicsBody

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`PhysicsBody.mass` | `Forma.Physics.Configure` → `options.mass` | `number` | kg | [0.01, 100000] | authority_write | standalone, server | `prop-accept-PhysicsBody-mass`, `prop-reject-PhysicsBody-mass`
`PhysicsBody.linearDamping` | `Forma.Physics.Configure` → `options.linearDamping` | `number` | 1/s | [0, 100] | authority_write | standalone, server | `prop-accept-PhysicsBody-linearDamping`, `prop-reject-PhysicsBody-linearDamping`
`PhysicsBody.angularDamping` | `Forma.Physics.Configure` → `options.angularDamping` | `number` | 1/s | [0, 100] | authority_write | standalone, server | `prop-accept-PhysicsBody-angularDamping`, `prop-reject-PhysicsBody-angularDamping`
`PhysicsBody.simulated` | `Forma.Physics.Configure` → `options.simulated` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-PhysicsBody-simulated`, `prop-reject-PhysicsBody-simulated`
`PhysicsBody.collisionProfile` | `Forma.Physics.Configure` → `options.collisionProfile` | `FormaAssetId` | catalog profile ID | approved collision preset | authority_write | standalone, server | `prop-accept-PhysicsBody-collisionProfile`, `prop-reject-PhysicsBody-collisionProfile`
`PhysicsBody.densityKgM3` | `Forma.Physics.Configure` → `options.densityKgM3` | `number` | kg/m³ | [1, 30000] | authority_write | standalone, server | `prop-accept-PhysicsBody-densityKgM3`, `prop-reject-PhysicsBody-densityKgM3`
`PhysicsBody.centerOfMass` | `Forma.Physics.Configure` → `options.centerOfMass` | `FormaVector3` | m | finite components within 10000 m, sizes positive | authority_write | standalone, server | `prop-accept-PhysicsBody-centerOfMass`, `prop-reject-PhysicsBody-centerOfMass`
`PhysicsBody.friction` | `Forma.Physics.Configure` → `options.friction` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-PhysicsBody-friction`, `prop-reject-PhysicsBody-friction`
`PhysicsBody.restitution` | `Forma.Physics.Configure` → `options.restitution` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-PhysicsBody-restitution`, `prop-reject-PhysicsBody-restitution`
`PhysicsBody.gravity` | `Forma.Physics.Configure` → `options.gravity` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-PhysicsBody-gravity`, `prop-reject-PhysicsBody-gravity`

## PhysicsCreateConstraint

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`PhysicsCreateConstraint.kind` | `Forma.Physics.CreateConstraint` → `config.kind` | `FormaConstraintKind` | enum | fixed, hinge, spring, slider, ballJoint, cable | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-kind`, `prop-reject-PhysicsCreateConstraint-kind`
`PhysicsCreateConstraint.entityA` | `Forma.Physics.CreateConstraint` → `config.entityA` | `FormaEntityHandle` | record | valid FormaEntityHandle for this instance, matching the current generation | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-entityA`, `prop-reject-PhysicsCreateConstraint-entityA`
`PhysicsCreateConstraint.entityB` | `Forma.Physics.CreateConstraint` → `config.entityB` | `FormaEntityHandle` | record | valid FormaEntityHandle for this instance, matching the current generation | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-entityB`, `prop-reject-PhysicsCreateConstraint-entityB`
`PhysicsCreateConstraint.anchorA` | `Forma.Physics.CreateConstraint` → `config.anchorA` | `FormaVector3` | m | finite components within 10000 m, sizes positive | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-anchorA`, `prop-reject-PhysicsCreateConstraint-anchorA`
`PhysicsCreateConstraint.anchorB` | `Forma.Physics.CreateConstraint` → `config.anchorB` | `FormaVector3` | m | finite components within 10000 m, sizes positive | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-anchorB`, `prop-reject-PhysicsCreateConstraint-anchorB`
`PhysicsCreateConstraint.linearLimit` | `Forma.Physics.CreateConstraint` → `config.linearLimit` | `number` | m | [0.01, 10000] | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-linearLimit`, `prop-reject-PhysicsCreateConstraint-linearLimit`
`PhysicsCreateConstraint.angularLimitDeg` | `Forma.Physics.CreateConstraint` → `config.angularLimitDeg` | `number` | degrees | [0, 180] | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-angularLimitDeg`, `prop-reject-PhysicsCreateConstraint-angularLimitDeg`
`PhysicsCreateConstraint.stiffness` | `Forma.Physics.CreateConstraint` → `config.stiffness` | `number` | N/m | [0, 1e+06] | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-stiffness`, `prop-reject-PhysicsCreateConstraint-stiffness`
`PhysicsCreateConstraint.damping` | `Forma.Physics.CreateConstraint` → `config.damping` | `number` | N·s/m | [0, 100000] | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-damping`, `prop-reject-PhysicsCreateConstraint-damping`
`PhysicsCreateConstraint.breakForce` | `Forma.Physics.CreateConstraint` → `config.breakForce` | `number` | N | [0, 1e+07] | authority_write | standalone, server | `prop-accept-PhysicsCreateConstraint-breakForce`, `prop-reject-PhysicsCreateConstraint-breakForce`

## ReplicationPolicy

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`ReplicationPolicy.relevancyDistanceMetres` | `Forma.Replication.SetPolicy` → `policy.relevancyDistanceMetres` | `number` | metres | [5, 5000] | authority_write | server | `prop-accept-ReplicationPolicy-relevancyDistanceMetres`, `prop-reject-ReplicationPolicy-relevancyDistanceMetres`
`ReplicationPolicy.frequencyHz` | `Forma.Replication.SetPolicy` → `policy.frequencyHz` | `number` | Hz | [0.5, 60] | authority_write | server | `prop-accept-ReplicationPolicy-frequencyHz`, `prop-reject-ReplicationPolicy-frequencyHz`
`ReplicationPolicy.dormancy` | `Forma.Replication.SetDormancy` → `dormancy` | `FormaDormancyMode` | enum | awake &#124; dormantAll &#124; initialOnly &#124; never | authority_write | server | `prop-accept-ReplicationPolicy-dormancy`, `prop-reject-ReplicationPolicy-dormancy`
`ReplicationPolicy.visualDormancy` | `Forma.Replication.SetPolicy` → `policy.dormancy` | `FormaDormancyMode` | enum | awake, dormantAll, initialOnly, never | authority_write | server | `prop-accept-ReplicationPolicy-visualDormancy`, `prop-reject-ReplicationPolicy-visualDormancy`
`ReplicationPolicy.alwaysRelevant` | `Forma.Replication.SetPolicy` → `policy.alwaysRelevant` | `boolean` | flag | true or false | authority_write | server | `prop-accept-ReplicationPolicy-alwaysRelevant`, `prop-reject-ReplicationPolicy-alwaysRelevant`
`ReplicationPolicy.prediction` | `Forma.Replication.SetPolicy` → `policy.prediction` | `boolean` | flag | true or false | authority_write | server | `prop-accept-ReplicationPolicy-prediction`, `prop-reject-ReplicationPolicy-prediction`
`ReplicationPolicy.interpolationMs` | `Forma.Replication.SetPolicy` → `policy.interpolationMs` | `integer` | ms | [0, 500] | authority_write | server | `prop-accept-ReplicationPolicy-interpolationMs`, `prop-reject-ReplicationPolicy-interpolationMs`
`ReplicationPolicy.correctionMetres` | `Forma.Replication.SetPolicy` → `policy.correctionMetres` | `number` | m | [0, 10] | authority_write | server | `prop-accept-ReplicationPolicy-correctionMetres`, `prop-reject-ReplicationPolicy-correctionMetres`

## ScreenSetPostProcess

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`ScreenSetPostProcess.exposure` | `Forma.Screen.SetPostProcess` → `config.exposure` | `number` | EV | [-10, 10] | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-exposure`, `prop-reject-ScreenSetPostProcess-exposure`
`ScreenSetPostProcess.saturation` | `Forma.Screen.SetPostProcess` → `config.saturation` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-saturation`, `prop-reject-ScreenSetPostProcess-saturation`
`ScreenSetPostProcess.contrast` | `Forma.Screen.SetPostProcess` → `config.contrast` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-contrast`, `prop-reject-ScreenSetPostProcess-contrast`
`ScreenSetPostProcess.vignette` | `Forma.Screen.SetPostProcess` → `config.vignette` | `number` | ratio | [0, 1] | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-vignette`, `prop-reject-ScreenSetPostProcess-vignette`
`ScreenSetPostProcess.bloomIntensity` | `Forma.Screen.SetPostProcess` → `config.bloomIntensity` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-bloomIntensity`, `prop-reject-ScreenSetPostProcess-bloomIntensity`
`ScreenSetPostProcess.colorGrade` | `Forma.Screen.SetPostProcess` → `config.colorGrade` | `FormaAssetId` | asset ID | cooked compatible colorGrade in the signed fixture catalogue | read_write | standalone, client | `prop-accept-ScreenSetPostProcess-colorGrade`, `prop-reject-ScreenSetPostProcess-colorGrade`

## ServerSetConfig

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`ServerSetConfig.name` | `Forma.Server.SetConfig` → `config.name` | `string` | UTF-8 bytes | 1..64, no control characters, approved name | authority_write | server | `prop-accept-ServerSetConfig-name`, `prop-reject-ServerSetConfig-name`
`ServerSetConfig.capacity` | `Forma.Server.SetConfig` → `config.capacity` | `integer` | count | [1, 4096] | authority_write | server | `prop-accept-ServerSetConfig-capacity`, `prop-reject-ServerSetConfig-capacity`
`ServerSetConfig.tags` | `Forma.Server.SetConfig` → `config.tags` | `string[]` | entries | 0..16 unique approved tags | authority_write | server | `prop-accept-ServerSetConfig-tags`, `prop-reject-ServerSetConfig-tags`
`ServerSetConfig.region` | `Forma.Server.SetConfig` → `config.region` | `string` | UTF-8 bytes | 1..64, no control characters, approved region | authority_write | server | `prop-accept-ServerSetConfig-region`, `prop-reject-ServerSetConfig-region`
`ServerSetConfig.maintenance` | `Forma.Server.SetConfig` → `config.maintenance` | `boolean` | flag | true or false | authority_write | server | `prop-accept-ServerSetConfig-maintenance`, `prop-reject-ServerSetConfig-maintenance`

## VehicleHandling

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehicleHandling.engineTorque` | `Forma.VehicleHandling.SetProperty` → `torque` | `number` | N*m | [50, 5000] | authority_write | standalone, server | `prop-accept-VehicleHandling-engineTorque`, `prop-reject-VehicleHandling-engineTorque`
`VehicleHandling.torqueCurve` | `Forma.VehicleHandling.Apply` → `tuning.torqueCurve` | `FormaCurve` | RPM -> N*m | 2..16 ascending RPM keys in [0,maxRpm], output [0,torque] N·m, linear | authority_write | standalone, server | `prop-accept-VehicleHandling-torqueCurve`, `prop-reject-VehicleHandling-torqueCurve`
`VehicleHandling.horsepower` | `Forma.VehicleHandling.SetProperty` → `horsepower` | `number` | hp | [10, 3000] | authority_write | standalone, server | `prop-accept-VehicleHandling-horsepower`, `prop-reject-VehicleHandling-horsepower`
`VehicleHandling.maxRpm` | `Forma.VehicleHandling.SetProperty` → `maxRpm` | `number` | RPM | [1500, 20000] and > idleRpm | authority_write | standalone, server | `prop-accept-VehicleHandling-maxRpm`, `prop-reject-VehicleHandling-maxRpm`
`VehicleHandling.idleRpm` | `Forma.VehicleHandling.SetProperty` → `idleRpm` | `number` | RPM | [400, 3000] and < maxRpm | authority_write | standalone, server | `prop-accept-VehicleHandling-idleRpm`, `prop-reject-VehicleHandling-idleRpm`
`VehicleHandling.engineBraking` | `Forma.VehicleHandling.SetProperty` → `engineBraking` | `number` | normalized factor | [0, 2] | authority_write | standalone, server | `prop-accept-VehicleHandling-engineBraking`, `prop-reject-VehicleHandling-engineBraking`
`VehicleHandling.throttleResponse` | `Forma.VehicleHandling.SetProperty` → `throttleResponse` | `number` | normalized rate | [0.1, 5] | authority_write | standalone, server | `prop-accept-VehicleHandling-throttleResponse`, `prop-reject-VehicleHandling-throttleResponse`
`VehicleHandling.flywheelInertia` | `Forma.VehicleHandling.SetProperty` → `flywheelInertia` | `number` | kg*m^2 | [0.05, 5] | authority_write | standalone, server | `prop-accept-VehicleHandling-flywheelInertia`, `prop-reject-VehicleHandling-flywheelInertia`
`VehicleHandling.forcedInductionBoost` | `Forma.VehicleHandling.SetProperty` → `forcedInductionBoost` | `number` | bar | [0, 4] | authority_write | standalone, server | `prop-accept-VehicleHandling-forcedInductionBoost`, `prop-reject-VehicleHandling-forcedInductionBoost`
`VehicleHandling.transmissionType` | `Forma.VehicleHandling.Apply` → `tuning.transmission` | `FormaTransmissionKind` | enum | automatic &#124; manual &#124; sequential | authority_write | standalone, server | `prop-accept-VehicleHandling-transmissionType`, `prop-reject-VehicleHandling-transmissionType`
`VehicleHandling.gearRatios` | `Forma.VehicleHandling.Apply` → `tuning.gears` | `number[]` | ratio | 1..10 positive descending gear ratios | authority_write | standalone, server | `prop-accept-VehicleHandling-gearRatios`, `prop-reject-VehicleHandling-gearRatios`
`VehicleHandling.finalDriveRatio` | `Forma.VehicleHandling.SetProperty` → `finalDriveRatio` | `number` | ratio | [1.5, 8.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-finalDriveRatio`, `prop-reject-VehicleHandling-finalDriveRatio`
`VehicleHandling.clutchStrength` | `Forma.VehicleHandling.SetProperty` → `clutchStrength` | `number` | normalized factor | [0.1, 10] | authority_write | standalone, server | `prop-accept-VehicleHandling-clutchStrength`, `prop-reject-VehicleHandling-clutchStrength`
`VehicleHandling.shiftDurationMs` | `Forma.VehicleHandling.SetProperty` → `shiftDurationMs` | `integer` | ms | [20, 1500] | authority_write | standalone, server | `prop-accept-VehicleHandling-shiftDurationMs`, `prop-reject-VehicleHandling-shiftDurationMs`
`VehicleHandling.differentialType` | `Forma.VehicleHandling.Apply` → `tuning.differential` | `FormaDifferentialKind` | enum | open &#124; limitedSlip &#124; locked &#124; torqueVectoring | authority_write | standalone, server | `prop-accept-VehicleHandling-differentialType`, `prop-reject-VehicleHandling-differentialType`
`VehicleHandling.drivetrain` | `Forma.VehicleHandling.Apply` → `tuning.drive` | `FormaDriveKind` | enum | front &#124; rear &#124; all &#124; tracked &#124; marine &#124; flight &#124; pedal &#124; custom | authority_write | standalone, server | `prop-accept-VehicleHandling-drivetrain`, `prop-reject-VehicleHandling-drivetrain`
`VehicleHandling.frontTorqueSplit` | `Forma.VehicleHandling.SetProperty` → `frontTorqueSplit` | `number` | fraction | [0, 1] (0=RWD, 1=FWD) | authority_write | standalone, server | `prop-accept-VehicleHandling-frontTorqueSplit`, `prop-reject-VehicleHandling-frontTorqueSplit`
`VehicleHandling.steeringAngle` | `Forma.VehicleHandling.SetProperty` → `steering` | `number` | degrees | [10, 75] | authority_write | standalone, server | `prop-accept-VehicleHandling-steeringAngle`, `prop-reject-VehicleHandling-steeringAngle`
`VehicleHandling.steeringSensitivity` | `Forma.VehicleHandling.SetProperty` → `steeringSensitivity` | `number` | multiplier | [0.2, 3.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-steeringSensitivity`, `prop-reject-VehicleHandling-steeringSensitivity`
`VehicleHandling.steeringSpeed` | `Forma.VehicleHandling.SetProperty` → `steeringSpeed` | `number` | deg/s | [30, 720] | authority_write | standalone, server | `prop-accept-VehicleHandling-steeringSpeed`, `prop-reject-VehicleHandling-steeringSpeed`
`VehicleHandling.steeringAssist` | `Forma.VehicleHandling.SetProperty` → `steeringAssist` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleHandling-steeringAssist`, `prop-reject-VehicleHandling-steeringAssist`
`VehicleHandling.rideHeight` | `Forma.VehicleHandling.SetProperty` → `rideHeight` | `number` | metres | [-0.15, 0.45] offset from baseline | authority_write | standalone, server | `prop-accept-VehicleHandling-rideHeight`, `prop-reject-VehicleHandling-rideHeight`
`VehicleHandling.suspensionStiffness` | `Forma.VehicleHandling.SetProperty` → `suspensionStiffness` | `number` | N/m | [5000, 250000] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspensionStiffness`, `prop-reject-VehicleHandling-suspensionStiffness`
`VehicleHandling.suspensionDamping` | `Forma.VehicleHandling.SetProperty` → `suspensionDamping` | `number` | N*s/m | [500, 50000] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspensionDamping`, `prop-reject-VehicleHandling-suspensionDamping`
`VehicleHandling.suspensionCompression` | `Forma.VehicleHandling.SetProperty` → `suspensionCompression` | `number` | damping ratio | [0.1, 2.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspensionCompression`, `prop-reject-VehicleHandling-suspensionCompression`
`VehicleHandling.suspensionRebound` | `Forma.VehicleHandling.SetProperty` → `suspensionRebound` | `number` | damping ratio | [0.1, 2.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspensionRebound`, `prop-reject-VehicleHandling-suspensionRebound`
`VehicleHandling.suspensionTravel` | `Forma.VehicleHandling.SetProperty` → `suspensionTravel` | `number` | metres | [0.04, 0.80] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspensionTravel`, `prop-reject-VehicleHandling-suspensionTravel`
`VehicleHandling.antiRollStiffness` | `Forma.VehicleHandling.SetProperty` → `antiRollStiffness` | `number` | N*m/rad | [0, 100000] | authority_write | standalone, server | `prop-accept-VehicleHandling-antiRollStiffness`, `prop-reject-VehicleHandling-antiRollStiffness`
`VehicleHandling.wheelRadius` | `Forma.VehicleHandling.SetProperty` → `wheelRadius` | `number` | metres | [0.15, 1.50] | authority_write | standalone, server | `prop-accept-VehicleHandling-wheelRadius`, `prop-reject-VehicleHandling-wheelRadius`
`VehicleHandling.wheelWidth` | `Forma.VehicleHandling.SetProperty` → `wheelWidth` | `number` | metres | [0.05, 0.80] | authority_write | standalone, server | `prop-accept-VehicleHandling-wheelWidth`, `prop-reject-VehicleHandling-wheelWidth`
`VehicleHandling.wheelMass` | `Forma.VehicleHandling.SetProperty` → `wheelMass` | `number` | kg | [4, 250] | authority_write | standalone, server | `prop-accept-VehicleHandling-wheelMass`, `prop-reject-VehicleHandling-wheelMass`
`VehicleHandling.tirePressurePsi` | `Forma.VehicleHandling.SetProperty` → `tirePressurePsi` | `number` | PSI | [10, 120] | authority_write | standalone, server | `prop-accept-VehicleHandling-tirePressurePsi`, `prop-reject-VehicleHandling-tirePressurePsi`
`VehicleHandling.tireGrip` | `Forma.VehicleHandling.SetProperty` → `tireGrip` | `number` | coefficient | [0.2, 3.5] | authority_write | standalone, server | `prop-accept-VehicleHandling-tireGrip`, `prop-reject-VehicleHandling-tireGrip`
`VehicleHandling.tireFriction` | `Forma.VehicleHandling.SetProperty` → `tyreFriction` | `number` | coefficient | [0.1, 3.5] | authority_write | standalone, server | `prop-accept-VehicleHandling-tireFriction`, `prop-reject-VehicleHandling-tireFriction`
`VehicleHandling.brakeForce` | `Forma.VehicleHandling.SetProperty` → `brakeForce` | `number` | N | [500, 60000] | authority_write | standalone, server | `prop-accept-VehicleHandling-brakeForce`, `prop-reject-VehicleHandling-brakeForce`
`VehicleHandling.brakeBias` | `Forma.VehicleHandling.SetProperty` → `brakeBias` | `number` | fraction | [0.2, 0.8] (front share) | authority_write | standalone, server | `prop-accept-VehicleHandling-brakeBias`, `prop-reject-VehicleHandling-brakeBias`
`VehicleHandling.handbrakeForce` | `Forma.VehicleHandling.SetProperty` → `handbrakeForce` | `number` | N | [500, 40000] | authority_write | standalone, server | `prop-accept-VehicleHandling-handbrakeForce`, `prop-reject-VehicleHandling-handbrakeForce`
`VehicleHandling.absEnabled` | `Forma.VehicleHandling.Apply` → `tuning.absEnabled` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-VehicleHandling-absEnabled`, `prop-reject-VehicleHandling-absEnabled`
`VehicleHandling.chassisMass` | `Forma.VehicleHandling.SetProperty` → `mass` | `number` | kg | [80, 60000] | authority_write | standalone, server | `prop-accept-VehicleHandling-chassisMass`, `prop-reject-VehicleHandling-chassisMass`
`VehicleHandling.centerOfMass` | `Forma.VehicleHandling.Apply` → `tuning.centerOfMass` | `FormaVector3` | metres (local) | within cooked chassis bounds | authority_write | standalone, server | `prop-accept-VehicleHandling-centerOfMass`, `prop-reject-VehicleHandling-centerOfMass`
`VehicleHandling.dragCoefficient` | `Forma.VehicleHandling.SetProperty` → `dragCoefficient` | `number` | Cd | [0.05, 2.5] | authority_write | standalone, server | `prop-accept-VehicleHandling-dragCoefficient`, `prop-reject-VehicleHandling-dragCoefficient`
`VehicleHandling.downforce` | `Forma.VehicleHandling.SetProperty` → `downforce` | `number` | Cl coefficient | [0, 5.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-downforce`, `prop-reject-VehicleHandling-downforce`
`VehicleHandling.tractionControl` | `Forma.VehicleHandling.Apply` → `tuning.tractionControl` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-VehicleHandling-tractionControl`, `prop-reject-VehicleHandling-tractionControl`
`VehicleHandling.stabilityControl` | `Forma.VehicleHandling.Apply` → `tuning.stabilityControl` | `boolean` | flag | true &#124; false | authority_write | standalone, server | `prop-accept-VehicleHandling-stabilityControl`, `prop-reject-VehicleHandling-stabilityControl`
`VehicleHandling.cruiseControlKph` | `Forma.VehicleHandling.SetProperty` → `cruiseControlKph` | `number` | km/h | [0, 250] (0=off) | authority_write | standalone, server | `prop-accept-VehicleHandling-cruiseControlKph`, `prop-reject-VehicleHandling-cruiseControlKph`
`VehicleHandling.speedLimitKph` | `Forma.VehicleHandling.SetProperty` → `speedLimitKph` | `number` | km/h | [10, 500] | authority_write | standalone, server | `prop-accept-VehicleHandling-speedLimitKph`, `prop-reject-VehicleHandling-speedLimitKph`
`VehicleHandling.marineBuoyancy` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.buoyancy` | `number` | factor | [0.1, 5.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-marineBuoyancy`, `prop-reject-VehicleHandling-marineBuoyancy`
`VehicleHandling.aircraftLiftCoefficient` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.liftCoefficient` | `number` | Cl | [0.1, 5.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-aircraftLiftCoefficient`, `prop-reject-VehicleHandling-aircraftLiftCoefficient`
`VehicleHandling.rotorcraftCollectiveLift` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.collectiveLift` | `number` | factor | [0.2, 4.0] | authority_write | standalone, server | `prop-accept-VehicleHandling-rotorcraftCollectiveLift`, `prop-reject-VehicleHandling-rotorcraftCollectiveLift`
`VehicleHandling.suspension` | `Forma.VehicleHandling.Apply` → `tuning.suspension` | `number` | N/m | [5000, 250000] | authority_write | standalone, server | `prop-accept-VehicleHandling-suspension`, `prop-reject-VehicleHandling-suspension`
`VehicleHandling.traction` | `Forma.VehicleHandling.Apply` → `tuning.traction` | `number` | multiplier | [0.1, 3.5] | authority_write | standalone, server | `prop-accept-VehicleHandling-traction`, `prop-reject-VehicleHandling-traction`
`VehicleHandling.steeringCurve` | `Forma.VehicleHandling.Apply` → `tuning.steeringCurve` | `FormaCurve` | km/h to multiplier | 2..16 strictly increasing nonnegative km/h keys, linear | authority_write | standalone, server | `prop-accept-VehicleHandling-steeringCurve`, `prop-reject-VehicleHandling-steeringCurve`
`VehicleHandling.tireProfile` | `Forma.VehicleHandling.Apply` → `tuning.tireProfile` | `FormaAssetId` | asset ID | cooked compatible tireProfile in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleHandling-tireProfile`, `prop-reject-VehicleHandling-tireProfile`
`VehicleHandling.brakePressureKpa` | `Forma.VehicleHandling.Apply` → `tuning.brakePressureKpa` | `number` | kPa | [0, 30000] | authority_write | standalone, server | `prop-accept-VehicleHandling-brakePressureKpa`, `prop-reject-VehicleHandling-brakePressureKpa`
`VehicleHandling.weightFrontRatio` | `Forma.VehicleHandling.Apply` → `tuning.weightFrontRatio` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleHandling-weightFrontRatio`, `prop-reject-VehicleHandling-weightFrontRatio`
`VehicleHandling.simulationProfile` | `Forma.VehicleHandling.Apply` → `tuning.simulationProfile` | `FormaAssetId` | asset ID | cooked compatible simulationProfile in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleHandling-simulationProfile`, `prop-reject-VehicleHandling-simulationProfile`
`VehicleHandling.inductionCurve` | `Forma.VehicleHandling.Apply` → `tuning.inductionCurve` | `FormaCurve` | RPM to multiplier | 2..16 strictly increasing nonnegative RPM keys, linear | authority_write | standalone, server | `prop-accept-VehicleHandling-inductionCurve`, `prop-reject-VehicleHandling-inductionCurve`
`VehicleHandling.maxThrustNewtons` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.maxThrustNewtons` | `number` | N | [0, 1e+07] | authority_write | standalone, server | `prop-accept-VehicleHandling-maxThrustNewtons`, `prop-reject-VehicleHandling-maxThrustNewtons`
`VehicleHandling.rudderAuthority` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.rudderAuthority` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-VehicleHandling-rudderAuthority`, `prop-reject-VehicleHandling-rudderAuthority`
`VehicleHandling.hullDrag` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.hullDrag` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-VehicleHandling-hullDrag`, `prop-reject-VehicleHandling-hullDrag`
`VehicleHandling.reverseThrustRatio` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.reverseThrustRatio` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleHandling-reverseThrustRatio`, `prop-reject-VehicleHandling-reverseThrustRatio`
`VehicleHandling.ballastKg` | `Forma.VehicleHandling.ApplyMarineProfile` → `profile.ballastKg` | `number` | kg | [0, 100000] | authority_write | standalone, server | `prop-accept-VehicleHandling-ballastKg`, `prop-reject-VehicleHandling-ballastKg`
`VehicleHandling.aircraftMaxThrustNewtons` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.maxThrustNewtons` | `number` | N | [0, 1e+07] | authority_write | standalone, server | `prop-accept-VehicleHandling-aircraftMaxThrustNewtons`, `prop-reject-VehicleHandling-aircraftMaxThrustNewtons`
`VehicleHandling.aircraftDragCoefficient` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.dragCoefficient` | `number` | ratio | [0, 4] | authority_write | standalone, server | `prop-accept-VehicleHandling-aircraftDragCoefficient`, `prop-reject-VehicleHandling-aircraftDragCoefficient`
`VehicleHandling.aileronRateDeg` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.aileronRateDeg` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-aileronRateDeg`, `prop-reject-VehicleHandling-aileronRateDeg`
`VehicleHandling.elevatorRateDeg` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.elevatorRateDeg` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-elevatorRateDeg`, `prop-reject-VehicleHandling-elevatorRateDeg`
`VehicleHandling.rudderRateDeg` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.rudderRateDeg` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-rudderRateDeg`, `prop-reject-VehicleHandling-rudderRateDeg`
`VehicleHandling.stallSpeedKph` | `Forma.VehicleHandling.ApplyAircraftProfile` → `profile.stallSpeedKph` | `number` | km/h | [0, 1500] | authority_write | standalone, server | `prop-accept-VehicleHandling-stallSpeedKph`, `prop-reject-VehicleHandling-stallSpeedKph`
`VehicleHandling.maxRotorRpm` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.maxRotorRpm` | `number` | rpm | [1, 5000] | authority_write | standalone, server | `prop-accept-VehicleHandling-maxRotorRpm`, `prop-reject-VehicleHandling-maxRotorRpm`
`VehicleHandling.cyclicPitchRate` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.cyclicPitchRate` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-cyclicPitchRate`, `prop-reject-VehicleHandling-cyclicPitchRate`
`VehicleHandling.cyclicRollRate` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.cyclicRollRate` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-cyclicRollRate`, `prop-reject-VehicleHandling-cyclicRollRate`
`VehicleHandling.tailRotorAuthority` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.tailRotorAuthority` | `number` | degrees/s | [0, 1440] | authority_write | standalone, server | `prop-accept-VehicleHandling-tailRotorAuthority`, `prop-reject-VehicleHandling-tailRotorAuthority`
`VehicleHandling.hoverAssist` | `Forma.VehicleHandling.ApplyRotorcraftProfile` → `profile.hoverAssist` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleHandling-hoverAssist`, `prop-reject-VehicleHandling-hoverAssist`

## VehicleVisuals

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehicleVisuals.primaryPaint` | `Forma.Vehicles.SetVisuals` → `visuals.primaryPaint` | `FormaColor` | RGBA [0,1] | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-primaryPaint`, `prop-reject-VehicleVisuals-primaryPaint`
`VehicleVisuals.secondaryPaint` | `Forma.Vehicles.SetVisuals` → `visuals.secondaryPaint` | `FormaColor` | RGBA [0,1] | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-secondaryPaint`, `prop-reject-VehicleVisuals-secondaryPaint`
`VehicleVisuals.paintFinish` | `Forma.Vehicles.SetVisuals` → `visuals.paintFinish` | `FormaPaintFinish` | enum | gloss &#124; metallic &#124; pearlescent &#124; matte &#124; chrome &#124; satin | authority_write | standalone, server | `prop-accept-VehicleVisuals-paintFinish`, `prop-reject-VehicleVisuals-paintFinish`
`VehicleVisuals.windowTint` | `Forma.Vehicles.SetVisuals` → `visuals.windowTint` | `number` | opacity [0,1] | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-windowTint`, `prop-reject-VehicleVisuals-windowTint`
`VehicleVisuals.wheelAsset` | `Forma.Vehicles.SetVisuals` → `visuals.wheelAsset` | `FormaAssetId` | catalog asset ID | must appear in GetCustomizationCatalog.wheels | authority_write | standalone, server | `prop-accept-VehicleVisuals-wheelAsset`, `prop-reject-VehicleVisuals-wheelAsset`
`VehicleVisuals.bodyKit` | `Forma.Vehicles.SetVisuals` → `visuals.bodyKit` | `FormaAssetId` | catalog asset ID | must appear in GetCustomizationCatalog.bodyKits | authority_write | standalone, server | `prop-accept-VehicleVisuals-bodyKit`, `prop-reject-VehicleVisuals-bodyKit`
`VehicleVisuals.spoiler` | `Forma.Vehicles.SetVisuals` → `visuals.spoiler` | `FormaAssetId` | catalog asset ID | must appear in GetCustomizationCatalog.spoilers | authority_write | standalone, server | `prop-accept-VehicleVisuals-spoiler`, `prop-reject-VehicleVisuals-spoiler`
`VehicleVisuals.livery` | `Forma.Vehicles.SetVisuals` → `visuals.livery` | `FormaAssetId` | catalog asset ID | must appear in GetCustomizationCatalog.liveries | authority_write | standalone, server | `prop-accept-VehicleVisuals-livery`, `prop-reject-VehicleVisuals-livery`
`VehicleVisuals.dirtLevel` | `Forma.Vehicles.SetVisuals` → `visuals.dirtLevel` | `number` | fraction | [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-dirtLevel`, `prop-reject-VehicleVisuals-dirtLevel`
`VehicleVisuals.plateText` | `Forma.Vehicles.SetPlate` → `text` | `string` | ASCII chars | 1..8 alphanumeric/space chars | authority_write | standalone, server | `prop-accept-VehicleVisuals-plateText`, `prop-reject-VehicleVisuals-plateText`
`VehicleVisuals.pearlescentTint` | `Forma.Vehicles.SetVisuals` → `visuals.pearlescentTint` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-pearlescentTint`, `prop-reject-VehicleVisuals-pearlescentTint`
`VehicleVisuals.interiorColor` | `Forma.Vehicles.SetVisuals` → `visuals.interiorColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-interiorColor`, `prop-reject-VehicleVisuals-interiorColor`
`VehicleVisuals.wheelColor` | `Forma.Vehicles.SetVisuals` → `visuals.wheelColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-wheelColor`, `prop-reject-VehicleVisuals-wheelColor`
`VehicleVisuals.bumperFront` | `Forma.Vehicles.SetVisuals` → `visuals.bumperFront` | `FormaAssetId` | asset ID | cooked compatible bumperFront in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-bumperFront`, `prop-reject-VehicleVisuals-bumperFront`
`VehicleVisuals.bumperRear` | `Forma.Vehicles.SetVisuals` → `visuals.bumperRear` | `FormaAssetId` | asset ID | cooked compatible bumperRear in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-bumperRear`, `prop-reject-VehicleVisuals-bumperRear`
`VehicleVisuals.exhaust` | `Forma.Vehicles.SetVisuals` → `visuals.exhaust` | `FormaAssetId` | asset ID | cooked compatible exhaust in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-exhaust`, `prop-reject-VehicleVisuals-exhaust`
`VehicleVisuals.roofMod` | `Forma.Vehicles.SetVisuals` → `visuals.roofMod` | `FormaAssetId` | asset ID | cooked compatible roofMod in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-roofMod`, `prop-reject-VehicleVisuals-roofMod`
`VehicleVisuals.hoodMod` | `Forma.Vehicles.SetVisuals` → `visuals.hoodMod` | `FormaAssetId` | asset ID | cooked compatible hoodMod in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-hoodMod`, `prop-reject-VehicleVisuals-hoodMod`
`VehicleVisuals.headlightColor` | `Forma.Vehicles.SetVisuals` → `visuals.headlightColor` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehicleVisuals-headlightColor`, `prop-reject-VehicleVisuals-headlightColor`
`VehicleVisuals.visualPlateText` | `Forma.Vehicles.SetVisuals` → `visuals.plateText` | `string` | UTF-8 bytes | 1..8 alphanumeric/space chars | authority_write | standalone, server | `prop-accept-VehicleVisuals-visualPlateText`, `prop-reject-VehicleVisuals-visualPlateText`
`VehicleVisuals.plateStyle` | `Forma.Vehicles.SetVisuals` → `visuals.plateStyle` | `string` | UTF-8 bytes | 1..64, no control characters, approved plateStyle | authority_write | standalone, server | `prop-accept-VehicleVisuals-plateStyle`, `prop-reject-VehicleVisuals-plateStyle`
`VehicleVisuals.decals` | `Forma.Vehicles.SetVisuals` → `visuals.decals` | `FormaDecal[]` | entries | 0..32 approved decals | authority_write | standalone, server | `prop-accept-VehicleVisuals-decals`, `prop-reject-VehicleVisuals-decals`
`VehicleVisuals.hiddenParts` | `Forma.Vehicles.SetVisuals` → `visuals.hiddenParts` | `string[]` | entries | 0..16 unique approved hiddenParts | authority_write | standalone, server | `prop-accept-VehicleVisuals-hiddenParts`, `prop-reject-VehicleVisuals-hiddenParts`
`VehicleVisuals.damageAppearance` | `Forma.Vehicles.SetVisuals` → `visuals.damageAppearance` | `FormaAssetId` | asset ID | cooked compatible damageAppearance in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehicleVisuals-damageAppearance`, `prop-reject-VehicleVisuals-damageAppearance`

## VehiclesConfigure

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehiclesConfigure.lights` | `Forma.Vehicles.Configure` → `controls.lights` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-VehiclesConfigure-lights`, `prop-reject-VehiclesConfigure-lights`
`VehiclesConfigure.openDoors` | `Forma.Vehicles.Configure` → `controls.openDoors` | `integer[]` | entries | 0..16 unique valid door indices | authority_write | standalone, server | `prop-accept-VehiclesConfigure-openDoors`, `prop-reject-VehiclesConfigure-openDoors`
`VehiclesConfigure.paint` | `Forma.Vehicles.Configure` → `controls.paint` | `FormaColor` | linear RGBA | each channel in [0, 1] | authority_write | standalone, server | `prop-accept-VehiclesConfigure-paint`, `prop-reject-VehiclesConfigure-paint`

## VehiclesSetEquipment

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehiclesSetEquipment.windows` | `Forma.Vehicles.SetEquipment` → `patch.windows` | `integer[]` | entries | 0..16 unique valid window indices | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-windows`, `prop-reject-VehiclesSetEquipment-windows`
`VehiclesSetEquipment.indicators` | `Forma.Vehicles.SetEquipment` → `patch.indicators` | `FormaIndicator` | enum | off, left, right, hazards | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-indicators`, `prop-reject-VehiclesSetEquipment-indicators`
`VehiclesSetEquipment.hornMs` | `Forma.Vehicles.SetEquipment` → `patch.hornMs` | `integer` | ms | [1, 2000] | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-hornMs`, `prop-reject-VehiclesSetEquipment-hornMs`
`VehiclesSetEquipment.siren` | `Forma.Vehicles.SetEquipment` → `patch.siren` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-siren`, `prop-reject-VehiclesSetEquipment-siren`
`VehiclesSetEquipment.livery` | `Forma.Vehicles.SetEquipment` → `patch.livery` | `FormaAssetId` | asset ID | cooked compatible livery in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-livery`, `prop-reject-VehiclesSetEquipment-livery`
`VehiclesSetEquipment.extras` | `Forma.Vehicles.SetEquipment` → `patch.extras` | `string[]` | entries | 0..16 unique approved extras | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-extras`, `prop-reject-VehiclesSetEquipment-extras`
`VehiclesSetEquipment.ignition` | `Forma.Vehicles.SetEquipment` → `patch.ignition` | `boolean` | flag | true or false | authority_write | standalone, server | `prop-accept-VehiclesSetEquipment-ignition`, `prop-reject-VehiclesSetEquipment-ignition`

## VehiclesSetSystems

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehiclesSetSystems.flight` | `Forma.Vehicles.SetSystems` → `patch.flight` | `FormaFlightControls` | record | valid FormaFlightControls for this instance, matching the current generation | authority_write | standalone, server | `prop-accept-VehiclesSetSystems-flight`, `prop-reject-VehiclesSetSystems-flight`
`VehiclesSetSystems.marine` | `Forma.Vehicles.SetSystems` → `patch.marine` | `FormaMarineControls` | record | valid FormaMarineControls for this instance, matching the current generation | authority_write | standalone, server | `prop-accept-VehiclesSetSystems-marine`, `prop-reject-VehiclesSetSystems-marine`
`VehiclesSetSystems.ground` | `Forma.Vehicles.SetSystems` → `patch.ground` | `FormaDriveAssist` | record | valid FormaDriveAssist for this instance, matching the current generation | authority_write | standalone, server | `prop-accept-VehiclesSetSystems-ground`, `prop-reject-VehiclesSetSystems-ground`

## VehiclesSetWheelCondition

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VehiclesSetWheelCondition.wear` | `Forma.Vehicles.SetWheelCondition` → `condition.wear` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehiclesSetWheelCondition-wear`, `prop-reject-VehiclesSetWheelCondition-wear`
`VehiclesSetWheelCondition.damage` | `Forma.Vehicles.SetWheelCondition` → `condition.damage` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehiclesSetWheelCondition-damage`, `prop-reject-VehiclesSetWheelCondition-damage`
`VehiclesSetWheelCondition.brakeWear` | `Forma.Vehicles.SetWheelCondition` → `condition.brakeWear` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-VehiclesSetWheelCondition-brakeWear`, `prop-reject-VehiclesSetWheelCondition-brakeWear`

## VoiceCreateChannel

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`VoiceCreateChannel.channel` | `Forma.Voice.CreateChannel` → `config.channel` | `string` | UTF-8 bytes | 1..64, no control characters, approved channel | authority_write | server | `prop-accept-VoiceCreateChannel-channel`, `prop-reject-VoiceCreateChannel-channel`
`VoiceCreateChannel.kind` | `Forma.Voice.CreateChannel` → `config.kind` | `FormaVoiceChannelKind` | enum | proximity, radio, call, team | authority_write | server | `prop-accept-VoiceCreateChannel-kind`, `prop-reject-VoiceCreateChannel-kind`
`VoiceCreateChannel.maxMembers` | `Forma.Voice.CreateChannel` → `config.maxMembers` | `integer` | count | [1, 256] | authority_write | server | `prop-accept-VoiceCreateChannel-maxMembers`, `prop-reject-VoiceCreateChannel-maxMembers`
`VoiceCreateChannel.spatial` | `Forma.Voice.CreateChannel` → `config.spatial` | `boolean` | flag | true or false | authority_write | server | `prop-accept-VoiceCreateChannel-spatial`, `prop-reject-VoiceCreateChannel-spatial`

## WeaponsConfigure

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`WeaponsConfigure.mode` | `Forma.Weapons.Configure` → `options.mode` | `string` | UTF-8 bytes | 1..64, no control characters, approved mode | authority_write | standalone, server | `prop-accept-WeaponsConfigure-mode`, `prop-reject-WeaponsConfigure-mode`
`WeaponsConfigure.recoil` | `Forma.Weapons.Configure` → `options.recoil` | `FormaAssetId` | asset ID | cooked compatible recoil in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-WeaponsConfigure-recoil`, `prop-reject-WeaponsConfigure-recoil`
`WeaponsConfigure.spread` | `Forma.Weapons.Configure` → `options.spread` | `FormaAssetId` | asset ID | cooked compatible spread in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-WeaponsConfigure-spread`, `prop-reject-WeaponsConfigure-spread`
`WeaponsConfigure.projectile` | `Forma.Weapons.Configure` → `options.projectile` | `FormaAssetId` | asset ID | cooked compatible projectile in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-WeaponsConfigure-projectile`, `prop-reject-WeaponsConfigure-projectile`
`WeaponsConfigure.attachments` | `Forma.Weapons.Configure` → `options.attachments` | `FormaAssetId[]` | entries | 0..16 unique approved attachments | authority_write | standalone, server | `prop-accept-WeaponsConfigure-attachments`, `prop-reject-WeaponsConfigure-attachments`
`WeaponsConfigure.skin` | `Forma.Weapons.Configure` → `options.skin` | `FormaAssetId` | asset ID | cooked compatible skin in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-WeaponsConfigure-skin`, `prop-reject-WeaponsConfigure-skin`
`WeaponsConfigure.accuracy` | `Forma.Weapons.Configure` → `options.accuracy` | `number` | ratio | [0, 1] | authority_write | standalone, server | `prop-accept-WeaponsConfigure-accuracy`, `prop-reject-WeaponsConfigure-accuracy`
`WeaponsConfigure.impactEffect` | `Forma.Weapons.Configure` → `options.impactEffect` | `FormaAssetId` | asset ID | cooked compatible impactEffect in the signed fixture catalogue | authority_write | standalone, server | `prop-accept-WeaponsConfigure-impactEffect`, `prop-reject-WeaponsConfigure-impactEffect`

## WeaponsSetAim

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`WeaponsSetAim.aiming` | `Forma.Weapons.SetAim` → `aim.aiming` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-WeaponsSetAim-aiming`, `prop-reject-WeaponsSetAim-aiming`
`WeaponsSetAim.scopeZoom` | `Forma.Weapons.SetAim` → `aim.scopeZoom` | `number` | ratio | [0, 10] | read_write | standalone, client | `prop-accept-WeaponsSetAim-scopeZoom`, `prop-reject-WeaponsSetAim-scopeZoom`
`WeaponsSetAim.crosshairVisible` | `Forma.Weapons.SetAim` → `aim.crosshairVisible` | `boolean` | flag | true or false | read_write | standalone, client | `prop-accept-WeaponsSetAim-crosshairVisible`, `prop-reject-WeaponsSetAim-crosshairVisible`
`WeaponsSetAim.crosshairStyle` | `Forma.Weapons.SetAim` → `aim.crosshairStyle` | `string` | UTF-8 bytes | 1..64, no control characters, approved crosshairStyle | read_write | standalone, client | `prop-accept-WeaponsSetAim-crosshairStyle`, `prop-reject-WeaponsSetAim-crosshairStyle`

## WebUIConfig

Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests
---|---|---|---|---|---|---|---
`WebUIConfig.opacity` | `Forma.WebUI.Configure` → `config.opacity` | `number` | fraction | [0, 1] | overrideable | standalone, client | `prop-accept-WebUIConfig-opacity`, `prop-reject-WebUIConfig-opacity`
`WebUIConfig.layer` | `Forma.WebUI.Configure` → `config.layer` | `integer` | z-order | [-100, 100] | overrideable | standalone, client | `prop-accept-WebUIConfig-layer`, `prop-reject-WebUIConfig-layer`
`WebUIConfig.resolution` | `Forma.WebUI.Configure` → `config.resolution` | `FormaVector2` | pixels | [64..3840] x [64..2160] | overrideable | standalone, client | `prop-accept-WebUIConfig-resolution`, `prop-reject-WebUIConfig-resolution`
`WebUIConfig.size` | `Forma.WebUI.Configure` → `config.size` | `FormaVector2` | normalized/px | positive width & height | overrideable | standalone, client | `prop-accept-WebUIConfig-size`, `prop-reject-WebUIConfig-size`
`WebUIConfig.position` | `Forma.WebUI.Configure` → `config.position` | `FormaVector2` | viewport fraction | components [0,1] | read_write | standalone, client | `prop-accept-WebUIConfig-position`, `prop-reject-WebUIConfig-position`

