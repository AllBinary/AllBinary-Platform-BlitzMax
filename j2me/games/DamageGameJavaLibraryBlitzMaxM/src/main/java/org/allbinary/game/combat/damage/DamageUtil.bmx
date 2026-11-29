' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses LogUtil DamageableInterface Exception CollidableDestroyableDamageableLayer StringMaker CollidableCompositeLayer

Type DamageUtil Extends JObject
    Field logUtil_t:LogUtil
    Field COLLIDE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DamageUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.COLLIDE = "collide"
    End Method
    

    Method jinit_DamageUtil:DamageUtil()
        Self.jfields_DamageUtil()
        Return Self
    End Method
    

    Method process(damageableInterface_l:DamageableInterface, damageableInterface2:DamageableInterface)
        damageableInterface_l.damage(damageableInterface2.getDamage(0), 0)
    End Method
    

    Method debugDamage(collidableInterfaceCompositeInterface1:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(collidableInterfaceCompositeInterface)
        Local damage:Int = collidableDestroyableDamageableLayer_l.getDamage(0)
        If damage > 20000 Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Collision ")
            stringBuffer.append(collidableInterfaceCompositeInterface1.toString())
            stringBuffer.append(" with: ")
            stringBuffer.append(collidableInterfaceCompositeInterface.toString())
            stringBuffer.append(" damage: ")
            stringBuffer.appendint(damage)
            Self.logUtil_t.putF(stringBuffer.toString(), collidableInterfaceCompositeInterface1, Self.COLLIDE)
        End If
    End Method
End Type

Type DamageUtil_S
    Global jinst:DamageUtil_S
    Field instance:DamageUtil

    Function jc:DamageUtil_S()
        If jinst = Null Then
            jinst = New DamageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DamageUtil.jinit_DamageUtil()
    End Method
    

    Function getInstance:DamageUtil()
        Return DamageUtil_S.jc().instance
    End Function
End Type

