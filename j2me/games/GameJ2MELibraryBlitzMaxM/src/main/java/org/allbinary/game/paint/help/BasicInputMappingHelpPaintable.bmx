' Generated Code Do Not Modify
' package org.allbinary.game.paint.help
' juses HelpPaintable GameInputMapping GameKeyFactory GameKey BasicColorFactory BasicColor PlatformInputMappingFactory PersistentInputMapping StringMaker BasicArrayList Input CommonSeps

Type BasicInputMappingHelpPaintable Extends HelpPaintable
    Field gameInputMappingArray_BasicInputMappingHelpPaintable:GameInputMapping[]
    Field NONE_BasicInputMappingHelpPaintable:GameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicInputMappingHelpPaintable()
        Self.NONE_BasicInputMappingHelpPaintable = GameKeyFactory_S.getInstance().NONE
    End Method
    

    Method jinit_BasicInputMappingHelpPaintable:BasicInputMappingHelpPaintable(gameInputMappingArray:GameInputMapping[], basicColor_l:BasicColor)
        Self.jinit_HelpPaintable("Help Screen", BasicColorFactory_S.getInstance().BLACK, basicColor_l)
        Self.jfields_BasicInputMappingHelpPaintable()
        Self.gameInputMappingArray_BasicInputMappingHelpPaintable = gameInputMappingArray
        Self.update(Self.NONE_BasicInputMappingHelpPaintable, Self.NONE_BasicInputMappingHelpPaintable)
        Return Self
    End Method
    

    Method update(selectedGameKey:GameKey, selectedInput:Input)
        Local gameKeyMapping:PersistentInputMapping = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance()
        Local EQUAL:String = " = "
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.gameInputMappingArray_BasicInputMappingHelpPaintable.Length
        Local keyInfo:String[] = New String[size]
        Local gameInputMapping_l:GameInputMapping
        Local gameKey_l:GameKey
        Local list:BasicArrayList
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            gameInputMapping_l = Self.gameInputMappingArray_BasicInputMappingHelpPaintable[index]
            gameKey_l = gameInputMapping_l.getGameKey()
            list = BasicArrayList(gameKeyMapping.getInputMapping().getMappedInput(gameKey_l))
            stringMaker_l.delete_(0, stringMaker_l.length())
            keyInfo[index] = stringMaker_l.append(gameInputMapping_l.getName()).append(EQUAL).append(Self.get(list)).toString()
                index :+ 1
            Wend
        End If
        Super.setInputInfoP(keyInfo)
    End Method
    

    Method get:String(keyList:BasicArrayList)
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local AND_:String = "and "
        Local key:Input
        Local size:Int = keyList.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            key = Input(keyList.objectArray[index])
            stringBuffer.append(key.getName())
            If (index + 1) < keyList.size() Then
                If keyList.size() = 2 Then
                    stringBuffer.append(commonSeps_l.SPACE).append(AND_)
                Else
                    If (index + 2) = keyList.size() Then
                        stringBuffer.append(commonSeps_l.COMMA_SEP)
                        stringBuffer.append(AND_)
                    Else
                        stringBuffer.append(commonSeps_l.COMMA_SEP)
                    End If
                End If
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type BasicInputMappingHelpPaintable_S
    Global jinst:BasicInputMappingHelpPaintable_S

    Function jc:BasicInputMappingHelpPaintable_S()
        If jinst = Null Then
            jinst = New BasicInputMappingHelpPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

