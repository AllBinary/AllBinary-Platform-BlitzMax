' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Interface RTSInterface
    Method isSelfUpgradeable:Int()
    Method isCompleted:Int()
    Method getPercentComplete:Int()
    Method getLevel:Int()
    Method getMaxLevel:Int()
    Method getCost:Int()
    Method downgrade()
    Method getDowngradeCost:Int()
    Method isDowngradeable:Int()
    Method getUpgradeCost:Int()
    Method isUpgradeable:Int()
    Method upgrade()
End Interface

Type RTSInterface_S
    Global jinst:RTSInterface_S

    Function jc:RTSInterface_S()
        If jinst = Null Then
            jinst = New RTSInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

