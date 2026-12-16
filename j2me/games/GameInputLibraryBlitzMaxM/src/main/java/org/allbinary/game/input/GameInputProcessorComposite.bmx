' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInput GameInputProcessorInterface BasicArrayListD BasicArrayList Exception StringMaker

Type GameInputProcessorComposite Extends PlayerGameInput
    Field name_GameInputProcessorComposite:String
    Field gameInputProcessorInterface_GameInputProcessorComposite_t:GameInputProcessorInterface
    Field NAME_LABEL_GameInputProcessorComposite:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputProcessorComposite()
        Self.NAME_LABEL_GameInputProcessorComposite = " GameInputProcessorInterface: "
    End Method
    

    Method jinit_GameInputProcessorComposite:GameInputProcessorComposite(name:String, gameInputProcessorInterface_l:GameInputProcessorInterface)
        Self.jinit_PlayerGameInput(New BasicArrayListD.jinit_BasicArrayListD(), New BasicArrayListD.jinit_BasicArrayListD(), -1)
        Self.jfields_GameInputProcessorComposite()
        Self.name_GameInputProcessorComposite = name
        Self.gameInputProcessorInterface_GameInputProcessorComposite_t = gameInputProcessorInterface_l
        Return Self
    End Method
    

    Method update()
        Try
            Local list:BasicArrayList = Self.getGameKeyEventList()
            Self.gameInputProcessorInterface_GameInputProcessorComposite_t.onInput(list)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(Self.NAME_LABEL_GameInputProcessorComposite).append(Self.name_GameInputProcessorComposite).toString()
    End Method
End Type

Type GameInputProcessorComposite_S
    Global jinst:GameInputProcessorComposite_S

    Function jc:GameInputProcessorComposite_S()
        If jinst = Null Then
            jinst = New GameInputProcessorComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

