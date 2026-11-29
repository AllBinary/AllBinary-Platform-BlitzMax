' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthInterface NullHealthListener HealthListenerInterface StringMaker CommonSeps ForcedLogUtil

Type Health Extends JObject Implements HealthInterface
    Field health_Health:Int
    Field maxHealth_Health:Int
    Field healthListenerInterface_Health_t:HealthListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Health()
        Self.healthListenerInterface_Health_t = NullHealthListener_S.jc().NULL_HEALTH_LISTENER
    End Method
    

    Method jinit_Health:Health(maxHealth:Int)
        Self.jfields_Health()
        Self.setMaxHealth(maxHealth)
        Self.setHealth(maxHealth)
        Return Self
    End Method
    

    Method heal(ahealth:Int)
        Local newHealth:Int = Self.getHealth() + ahealth
        If newHealth > Self.getMaxHealth() Then
            Self.setHealth(Self.getMaxHealth())
        Else
            Self.setHealth(newHealth)
        End If
    End Method
    

    Method healMax()
        Self.setHealth(Self.getMaxHealth())
    End Method
    

    Method isDamaged:Int()
        If Self.getHealth() <> Self.getMaxHealth() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method damage(ahealth:Int)
        If ahealth < 0 Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("******* Trying to heal when damaging. Damage: ")
            stringBuffer.appendint(ahealth)
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            stringBuffer.append(Self.toString())
            ForcedLogUtil_S.log(stringBuffer.toString(), Self)
            Return
        End If
        Local health_l:Int = Self.getHealth() - ahealth
        Self.setHealth(health_l)
    End Method
    

    Method isAlive:Int()
        If Self.getHealth() <= 0 Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method getMaxHealth:Int()
        Return Self.maxHealth_Health
    End Method
    

    Method setMaxHealth(maxHealth:Int)
        Self.maxHealth_Health = maxHealth
    End Method
    

    Method setHealth(health_l:Int)
        If health_l > Self.getMaxHealth() Then
            Self.health_Health = Self.getMaxHealth()
        ElseIf health_l < 0 Then
            Self.health_Health = 0
        Else
            Self.health_Health = health_l
        End If
        If Self.healthListenerInterface_Health_t <> Null Then
            Self.healthListenerInterface_Health_t.onHealthChange()
        End If
    End Method
    

    Method getHealth:Int()
        Return Self.health_Health
    End Method
    

    Method addListener(healthGraphic:HealthListenerInterface)
        Self.healthListenerInterface_Health_t = healthGraphic
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Health_S.jc().HEALTH_LABEL)
        stringBuffer.appendint(Self.health_Health)
        stringBuffer.append(Health_S.jc().MAX_HEALTH_LABEL)
        stringBuffer.appendint(Self.maxHealth_Health)
        Return stringBuffer.toString()
    End Method
End Type

Type Health_S
    Global jinst:Health_S
    Field NULL_HEALTH:Health
    Field NAME:String
    Field HEALTH_LABEL:String
    Field MAX_HEALTH_LABEL:String

    Function jc:Health_S()
        If jinst = Null Then
            jinst = New Health_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_HEALTH = New Health.jinit_Health(0)
        Self.NAME = "Health Resource"
        Self.HEALTH_LABEL = "Health: "
        Self.MAX_HEALTH_LABEL = " Max: "
    End Method
End Type

