# FAIStimulus

FAIStimulus - single AI perception stimulus record produced by a sense (e.g. sight).

[Source](https://www.pubgmobile.com/en/event/wowapiwiki/#/api/l2/FAIStimulus)

**Runtime** · Server, Client

**Group** · DataTypes

## Fields

### `Age` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Time elapsed since stimulus was sensed, in seconds.

### `ExpirationAge` · `number`

**Runtime** · Server, Client

**Mode** · READ_ONLY

Age at which the stimulus expires and gets forgotten.

### `ReceiverLocation` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

World location of the receiver when the stimulus was sensed.

### `StimulusLocation` · `FVector`

**Runtime** · Server, Client

**Mode** · READ_WRITE

World location where the stimulus was generated.

### `Strength` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Stimulus strength; negative or zero usually means not sensed.

### `Tag` · `string`

**Runtime** · Server, Client

**Mode** · READ_WRITE

Custom tag attached to the stimulus.

### `bSuccessfullySensed` · `boolean`

**Runtime** · Server, Client

**Mode** · READ_ONLY

True when the stimulus was actually sensed (e.g. sight test passed).

### `fExtraData_0` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined float payload slot 0.

### `fExtraData_1` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined float payload slot 1.

### `fExtraData_2` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined float payload slot 2.

### `iExtraData_0` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined integer payload slot 0.

### `iExtraData_1` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined integer payload slot 1.

### `iExtraData_2` · `number`

**Runtime** · Server, Client

**Mode** · READ_WRITE

User-defined integer payload slot 2.
