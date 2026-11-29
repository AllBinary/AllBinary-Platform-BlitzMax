' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses LogUtil CommonStrings ImageTypes BasicArrayList InputImageType InputImageIOInterfaceFactory ImageIOInterface ImageActionScriptOutputInterface JLong Exception

Type ImageActionScriptOutputProcessor Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageActionScriptOutputProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageActionScriptOutputProcessor:ImageActionScriptOutputProcessor()
        Self.jfields_ImageActionScriptOutputProcessor()
        Return Self
    End Method
End Type

Type ImageActionScriptOutputProcessor_S
    Global jinst:ImageActionScriptOutputProcessor_S

    Function jc:ImageActionScriptOutputProcessor_S()
        If jinst = Null Then
            jinst = New ImageActionScriptOutputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function process(imageActionScriptOutputInterface_l:ImageActionScriptOutputInterface, frame:JLong)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF("Start - Processing at: " + imageActionScriptOutputInterface_l.toString(), "ImageActionScriptOutputProcessor", commonStrings_l.PROCESS)
        Local imageTypes_l:ImageTypes = imageActionScriptOutputInterface_l.getImageTypes()
        Local vector:BasicArrayList = imageTypes_l.getVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local imageType:InputImageType = InputImageType(vector.get(index))
            Local imageIOInterface_l:ImageIOInterface = InputImageIOInterfaceFactory_S.getInstance(imageType)
            imageIOInterface_l.save(frame)
                index :+ 1
            Wend
        End If
    End Function
End Type

