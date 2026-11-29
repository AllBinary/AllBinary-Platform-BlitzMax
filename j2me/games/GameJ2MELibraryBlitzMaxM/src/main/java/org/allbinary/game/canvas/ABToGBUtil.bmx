' Generated Code Do Not Modify
' package org.allbinary.game.canvas
' juses NullCanvas Canvas AllBinaryGameLayerManager

Type ABToGBUtil Extends JObject
    Field abCanvas:Canvas
    Field allBinaryGameLayerManager_t:AllBinaryGameLayerManager

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ABToGBUtil()
        Self.abCanvas = NullCanvas_S.jc().NULL_CANVAS
        Self.allBinaryGameLayerManager_t = AllBinaryGameLayerManager_S.getNullInstance()
    End Method

    Method jinit_ABToGBUtil:ABToGBUtil()
        Self.jfields_ABToGBUtil()
        Return Self
    End Method
End Type

Type ABToGBUtil_S
    Global jinst:ABToGBUtil_S
    Field instance:ABToGBUtil

    Function jc:ABToGBUtil_S()
        If jinst = Null Then
            jinst = New ABToGBUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ABToGBUtil.jinit_ABToGBUtil()
    End Method
    

    Function getInstance:ABToGBUtil()
        Return ABToGBUtil_S.jc().instance
    End Function
End Type

