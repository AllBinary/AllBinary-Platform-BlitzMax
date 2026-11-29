' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses MeteredGameObject HitPointGameObjectInterface BufferedImage JInteger Exception CommonSeps StringMaker

Type HitPointGameObject Extends MeteredGameObject Implements HitPointGameObjectInterface
    Field damaged_HitPointGameObject:Int
    Field closeDeath_HitPointGameObject:Int
    Field HP_LABEL_HitPointGameObject:String
    Field IS_DAMAGED_LABEL_HitPointGameObject:String
    Field IS_CLOSE_DEATH_LABEL_HitPointGameObject:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HitPointGameObject()
        Self.damaged_HitPointGameObject = False
        Self.closeDeath_HitPointGameObject = False
        Self.HP_LABEL_HitPointGameObject = "HP: "
        Self.IS_DAMAGED_LABEL_HitPointGameObject = "isDamaged: "
        Self.IS_CLOSE_DEATH_LABEL_HitPointGameObject = "isCloseDeath: "
    End Method
    

    Method jinit_HitPointGameObject:HitPointGameObject(bufferedImage_l:BufferedImage[], minX:JInteger, maxX:JInteger, y:JInteger)
        Self.jinit_MeteredGameObject(bufferedImage_l, minX, maxX, y)
        Self.jfields_HitPointGameObject()
        If Self.getRatios()[bufferedImage_l.Length - 1].doubleValue() < Double(1.0:Float) Then
            Self.setDamaged(True)
        Else
            Self.setDamaged(False)
        End If
        If Self.getRatios()[bufferedImage_l.Length - 1].doubleValue() > Double(0.25:Float) Then
            Self.closeDeath_HitPointGameObject = False
        Else
            Self.closeDeath_HitPointGameObject = True
        End If
        Return Self
    End Method
    

    Method isMoreThan:Int(aFloat:Float)
        If Self.getRatios()[Self.getRatios().Length - 1].doubleValue() > Double(aFloat) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isCloseDeath:Int()
        Return Self.closeDeath_HitPointGameObject
    End Method
    

    Method setCloseDeath(closeDeath:Int)
        Self.closeDeath_HitPointGameObject = closeDeath
    End Method
    

    Method isDamaged:Int()
        Return Self.damaged_HitPointGameObject
    End Method
    

    Method setDamaged(damaged:Int)
        Self.damaged_HitPointGameObject = damaged
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.HP_LABEL_HitPointGameObject)
        stringBuffer.append(Super.toString())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.IS_DAMAGED_LABEL_HitPointGameObject)
        stringBuffer.appendboolean(Self.isDamaged())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(Self.IS_CLOSE_DEATH_LABEL_HitPointGameObject)
        stringBuffer.appendboolean(Self.isCloseDeath())
        Return stringBuffer.toString()
    End Method
End Type

Type HitPointGameObject_S
    Global jinst:HitPointGameObject_S

    Function jc:HitPointGameObject_S()
        If jinst = Null Then
            jinst = New HitPointGameObject_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

