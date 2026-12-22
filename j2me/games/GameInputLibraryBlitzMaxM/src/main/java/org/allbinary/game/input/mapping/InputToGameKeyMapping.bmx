' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses InputMapping NullUtil GameKeyFactory GameKey InputFactory Input BasicArrayList StringMaker CommonLabels StringUtil BasicArrayListD PreLogUtil CommonSeps Exception Canvas Throwable

Type InputToGameKeyMapping Extends InputMapping
    Field gameKeyFactory_InputToGameKeyMapping_t:GameKeyFactory
    Field mappedGameKeys_InputToGameKeyMapping:GameKey[]
    Field platformToGameKeyMapping_InputToGameKeyMapping:GameKey[]
    Field negativePlatformToGameKeyMapping:GameKey[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputToGameKeyMapping()
        Self.gameKeyFactory_InputToGameKeyMapping_t = GameKeyFactory_S.getInstance()
        Self.mappedGameKeys_InputToGameKeyMapping = [GameKey(Self.gameKeyFactory_InputToGameKeyMapping_t.UP), GameKey(Self.gameKeyFactory_InputToGameKeyMapping_t.DOWN), GameKey(Self.gameKeyFactory_InputToGameKeyMapping_t.LEFT), GameKey(Self.gameKeyFactory_InputToGameKeyMapping_t.RIGHT)]
        Self.platformToGameKeyMapping_InputToGameKeyMapping = New GameKey[InputFactory_S.getInstance().MAX]
        Self.negativePlatformToGameKeyMapping = New GameKey[0]
    End Method
    

    Method jinit_InputToGameKeyMapping:InputToGameKeyMapping()
        Self.jinit_InputMapping()
        Self.jfields_InputToGameKeyMapping()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.clear()
        Return Self
    End Method
    

    Method clear()
        If 1 Then
            Local index:Int = Self.platformToGameKeyMapping_InputToGameKeyMapping.Length - 1
            #jl1
            While index >= 0
            Self.platformToGameKeyMapping_InputToGameKeyMapping[index] = Self.gameKeyFactory_InputToGameKeyMapping_t.NONE
                index :- 1
            Wend
        End If
    End Method
    

    Method removeAll()
        Super.removeAll()
        Self.clear()
    End Method
    

    Method addMapping(jerased_inputToGameKeyMapping_l:Object)
        Local inputToGameKeyMapping_l:InputToGameKeyMapping = InputToGameKeyMapping(jerased_inputToGameKeyMapping_l)
        If 1 Then
            Local index:Int = inputToGameKeyMapping_l.getMaxMappable() - 1
            #jl2
            While index >= 0
            Local input_l:Input = inputToGameKeyMapping_l.getInstance(index)
            If Object(input_l) <> Object(Self.gameKeyFactory_InputToGameKeyMapping_t.NONE) Then
                Self.addAll(input_l, inputToGameKeyMapping_l.getMappedInput(input_l))
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method addAll(input_l:Input, list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl3
            While index >= 0
            Local mappedToInput:Input = Input(list.objectArray[index])
            Self.add(input_l, mappedToInput)
                index :- 1
            Wend
        End If
    End Method
    

    Method add(input_l:Input, mappedToInput:Input)
        Super.add(input_l, mappedToInput)
        Self.set(input_l, mappedToInput)
    End Method
    

    Method remove(input_l:Input, mappedToInput:Input)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(StringUtil_S.getInstance().toString(input_l)).append(" == ").append(StringUtil_S.getInstance().toString(mappedToInput)).toString(), Self, "InputToGameKeyMapping::remove")
        Super.remove(input_l, mappedToInput)
        Self.set(input_l, Self.gameKeyFactory_InputToGameKeyMapping_t.NONE)
    End Method
    

    Method set(input_l:Input, mappedToInput:Input)
        Local id:Int = mappedToInput.getId()
        If (id >= 0) And (id < Self.platformToGameKeyMapping_InputToGameKeyMapping.Length) Then
            Self.platformToGameKeyMapping_InputToGameKeyMapping[id] = GameKey(input_l)
        End If
    End Method
    

    Method getMaxMappable:Int()
        Return Self.platformToGameKeyMapping_InputToGameKeyMapping.Length
    End Method
    

    Method getReverseInstance:BasicArrayList(id:Int)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < Self.platformToGameKeyMapping_InputToGameKeyMapping.Length
            If Self.platformToGameKeyMapping_InputToGameKeyMapping[index].getId() = id Then
                Local input_l:Input = inputFactory_l.getInstanceById(index)
                If input_l <> Null Then
                    list.add(input_l)
                End If
            End If
                index :+ 1
            Wend
        End If
        Return list
    End Method
    

    Method initGameKey(canvas_l:Canvas, gameKey_l:GameKey)
        Local key:Int = canvas_l.getKeyCode(gameKey_l.getId())
        If (key < 0) And (-key < Self.negativePlatformToGameKeyMapping.Length) Then
            Self.negativePlatformToGameKeyMapping[-key] = gameKey_l
        ElseIf key > 0 Then
            If Self.platformToGameKeyMapping_InputToGameKeyMapping[key] = Self.gameKeyFactory_InputToGameKeyMapping_t.NONE Then
                Self.platformToGameKeyMapping_InputToGameKeyMapping[key] = gameKey_l
            End If
        Else
            Local jhaN77765:String = New StringMaker.jinit_StringMaker().append(gameKey_l.toString()).append(CommonSeps_S.getInstance().COLON_SEP).appendint(key).toString(); PreLogUtil_S.putOE(jhaN77765, Self, Self.commonStrings_t.INIT, New Exception.jinit_Exception())
        End If
    End Method
    

    Method getSmallestCanvasGameKeyCode:Int(canvas_l:Canvas)
        Local nextKey:Int = 0
        Local smallestKey:Int = 0
        If 1 Then
            Local index:Int = Self.mappedGameKeys_InputToGameKeyMapping.Length
            #jl5
            While JR.preAddI(index, -1) >= 0
            nextKey = canvas_l.getKeyCode(Self.mappedGameKeys_InputToGameKeyMapping[index].getId())
            If nextKey < smallestKey Then
                smallestKey = nextKey
            End If
            Wend
        End If
        Return smallestKey
    End Method
    

    Method init(canvas_l:Canvas)
        Try
            Local negativePlatformToGameKeyMapping:GameKey[] = New GameKey[0]
            Local smallestKey:Int = Self.getSmallestCanvasGameKeyCode(canvas_l)
            If smallestKey < 0 Then
                smallestKey :- 1
                If smallestKey < -256 Then
                    smallestKey = -256
                End If
                negativePlatformToGameKeyMapping = New GameKey[-smallestKey]
                If 1 Then
                    Local index:Int = negativePlatformToGameKeyMapping.Length
                    #jl6
                    While JR.preAddI(index, -1) >= 0
                    negativePlatformToGameKeyMapping[index] = Self.gameKeyFactory_InputToGameKeyMapping_t.NONE
                    Wend
                End If
                Self.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping
            End If
            If 1 Then
                Local index:Int = Self.mappedGameKeys_InputToGameKeyMapping.Length
                #jl7
                While JR.preAddI(index, -1) >= 0
                Self.initGameKey(canvas_l, Self.mappedGameKeys_InputToGameKeyMapping[index])
                Wend
            End If
        Catch t:Throwable
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.INIT, t)
        End Try
    End Method
    

    Method getInstanceForCanvas:GameKey(canvas_l:Canvas, id:Int)
        If (id >= 0) And (id < Self.platformToGameKeyMapping_InputToGameKeyMapping.Length) Then
            Return Self.platformToGameKeyMapping_InputToGameKeyMapping[id]
        ElseIf (id < 0) And (-id < Self.negativePlatformToGameKeyMapping.Length) Then
            Return Self.negativePlatformToGameKeyMapping[-id]
        Else
            Return Self.gameKeyFactory_InputToGameKeyMapping_t.NONE
        End If
        Return Null
    End Method
    

    Method getInstance:GameKey(id:Int)
        If (id >= 0) And (id < Self.platformToGameKeyMapping_InputToGameKeyMapping.Length) Then
            Return Self.platformToGameKeyMapping_InputToGameKeyMapping[id]
        ElseIf (id < 0) And (-id < Self.negativePlatformToGameKeyMapping.Length) Then
            Return Self.negativePlatformToGameKeyMapping[-id]
        Else
            Return Self.gameKeyFactory_InputToGameKeyMapping_t.NONE
        End If
        Return Null
    End Method
End Type

Type InputToGameKeyMapping_S
    Global jinst:InputToGameKeyMapping_S
    Field instance:Object

    Function jc:InputToGameKeyMapping_S()
        If jinst = Null Then
            jinst = New InputToGameKeyMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:InputToGameKeyMapping()
        If InputToGameKeyMapping_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            InputToGameKeyMapping_S.jc().instance = New InputToGameKeyMapping.jinit_InputToGameKeyMapping()
        End If
        Return InputToGameKeyMapping(InputToGameKeyMapping_S.jc().instance)
    End Function
End Type

