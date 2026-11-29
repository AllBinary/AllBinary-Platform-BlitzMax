' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea
' juses KeyListener Exception Document

Interface WorkAreaJPanelInterface Extends KeyListener
    Method getName:String()
    Method deselect()
    Method select_()
    Method changeZoom(factor:Int)
    Method explodeAll()
    Method autoRotate(increments:Int, totalAngle:Int)
    Method autoExplode(numberOfFrames:Int, explodeType:Int)
    Method autoMirror()
    Method play()
    Method stop()
    Method isPlaying:Int()
    Method toDocument:Document()
End Interface

Type WorkAreaJPanelInterface_S
    Global jinst:WorkAreaJPanelInterface_S

    Function jc:WorkAreaJPanelInterface_S()
        If jinst = Null Then
            jinst = New WorkAreaJPanelInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

