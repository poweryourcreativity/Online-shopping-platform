function deleteOrder(orderId) {
    if(confirm('确认要删除这条订单记录吗？')) {
        $.ajax({
            url: "/order/delete",
            type: "POST",
            data: {id: orderId},
            success: function(result){
                if(result.status == 1) {
                    layer.msg('删除成功');
                    setTimeout(function(){
                        window.location.reload();
                    }, 1000);
                } else {
                    layer.msg(result.message);
                }
            }
        });
    }
}