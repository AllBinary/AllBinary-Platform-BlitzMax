' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.renderer
' juses BasicArrayListD BasicArrayList OpenGLESImage GL10 Exception Image

Type AllBinaryRendererBase3 Extends JObject
    Field list_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryRendererBase3()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_AllBinaryRendererBase3:AllBinaryRendererBase3()
        Self.jfields_AllBinaryRendererBase3()
        Return Self
    End Method
    

    Method update(gl:GL10)
        #jl1
        While Self.list_t.size() > 0
            Local openGLESImage_l:OpenGLESImage = OpenGLESImage(Self.list_t.removeAt(0))
            If openGLESImage_l <> Null Then
                openGLESImage_l.set(gl)
            End If
        Wend
    End Method
    

    Method add(image_l:Image)
        Self.list_t.add(image_l)
    End Method
End Type

Type AllBinaryRendererBase3_S
    Global jinst:AllBinaryRendererBase3_S

    Function jc:AllBinaryRendererBase3_S()
        If jinst = Null Then
            jinst = New AllBinaryRendererBase3_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

