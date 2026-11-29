' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings SoundStrings SoundsFactoryInterface CommonLabels ProgressCanvasFactory ProgressCanvas Sound SmallIntegerSingletonFactory JInteger StringMaker Exception Player

Type Sounds Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_Sounds_t:CommonStrings
    Field soundStrings_Sounds_t:SoundStrings
    Field soundsFactoryInterface_Sounds_t:SoundsFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Sounds()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_Sounds_t = CommonStrings_S.getInstance()
        Self.soundStrings_Sounds_t = SoundStrings_S.getInstance()
    End Method
    

    Method jinit_Sounds:Sounds(soundsFactoryInterface_l:SoundsFactoryInterface)
        Self.jfields_Sounds()
        Self.soundsFactoryInterface_Sounds_t = soundsFactoryInterface_l
        Return Self
    End Method
    

    Method init()
        Self.logUtil_t.putF(Self.commonStrings_Sounds_t.START, Self, Self.commonStrings_Sounds_t.INIT)
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Self.soundsFactoryInterface_Sounds_t.init()
        Local soundInterfaceArray:Sound[] = Self.soundsFactoryInterface_Sounds_t.getSoundInterfaceArray()
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local indexInteger:JInteger
        Local indexString:String = ""
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < soundInterfaceArray.Length
            Local soundInterfaceCanBeNull:Sound = soundInterfaceArray[i]
            If soundInterfaceCanBeNull <> Null Then
                indexInteger = smallIntegerSingletonFactory_l.getAt(i)
                indexString = indexInteger.toString()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(commonLabels_l.INDEX_LABEL)
                stringBuffer.append(indexString)
                stringBuffer.append(Self.soundStrings_Sounds_t.SOUND)
                stringBuffer.append(JR.className(soundInterfaceCanBeNull))
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_Sounds_t.INIT)
                soundInterfaceCanBeNull.init()
                progressCanvas_l.addNormalPortion(100, New StringMaker.jinit_StringMaker().append(Self.soundStrings_Sounds_t.INIT_SOUND).append(indexString).toString())
            End If
                i :+ 1
            Wend
        End If
        Self.soundsFactoryInterface_Sounds_t.setInitialized(True)
        Self.logUtil_t.putF(Self.commonStrings_Sounds_t.END_, Self, Self.commonStrings_Sounds_t.INIT)
    End Method
    

    Method stopAll()
        Self.logUtil_t.putF(Self.commonStrings_Sounds_t.START, Self, Self.soundStrings_Sounds_t.STOP_ALL)
        Local soundInterfaceArray:Sound[] = Self.soundsFactoryInterface_Sounds_t.getSoundInterfaceArray()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Local player_l:Player
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < soundInterfaceArray.Length
            If soundInterfaceArray[index] <> Null Then
                player_l = soundInterfaceArray[index].getPlayerP()
                If player_l <> Null Then
                    player_l.stop()
                    progressCanvas_l.addPortion(100, Self.soundStrings_Sounds_t.STOPPING_SOUND, index)
                End If
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method closeAll()
        Self.logUtil_t.putF(Self.commonStrings_Sounds_t.START, Self, Self.soundStrings_Sounds_t.CLOSE_ALL)
        Local soundInterfaceArray:Sound[] = Self.soundsFactoryInterface_Sounds_t.getSoundInterfaceArray()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Local player_l:Player
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < soundInterfaceArray.Length
            If soundInterfaceArray[index] <> Null Then
                player_l = soundInterfaceArray[index].getPlayerP()
                If player_l <> Null Then
                    player_l.close()
                    progressCanvas_l.addPortion(100, Self.soundStrings_Sounds_t.CLOSING_SOUND, index)
                End If
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type Sounds_S
    Global jinst:Sounds_S

    Function jc:Sounds_S()
        If jinst = Null Then
            jinst = New Sounds_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

