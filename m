Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73C2606A32D
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=pR/OIWoi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsWNU2d3
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id EE51150372
	for <op-tee@archiver.kernel.org>; Fri, 18 Dec 2026 07:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797577698;
	bh=FVf2oPIMh01hnMstY8raWHzP5LIsGo5o6weYPoSl5LA=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=pR/OIWoi1UAMYqJP0ti/8ckCLYKDK3rM+1jSBWpYsIyMoLLJpqTi0Qhb2TvZ21kc7
	 HMFGidU6lKdE/y0tty1ZN3nxxznVURdXcoQ6S8raGjc0TyE4FEX7W+4ADlLEeSxcKq
	 8ABdkHNtVEuVfSGE0LFPBaaD7LtPUIbrjiCyat9iBSVaJMM4gZ1CJUZW7/axEzn7CD
	 tf8FFKRMg985kH1h6haU5jdnHSsQ3VyQfzOBSqcCV5A0RGeVikNq5H4BNHvy2zYSXx
	 QwHqrvxdFBRgxQ8aMDKhzgubZAIv92uwEFvGoa+jAa4aO9Cn6fCj8GdlBOjI4YWuQV
	 l6EqfwrRq55+g==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 5686A4388E
	for <op-tee@lists.trustedfirmware.org>; Fri, 18 Dec 2026 07:08:12 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsWNU2d3;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A7C0457F7;
	Fri, 18 Dec 2026 07:08:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639151F000D9;
	Fri, 18 Dec 2026 07:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577691;
	bh=I6TKy5OQm5KJX3EV4BLBR6eC7Ocj7exfzmq8Nws1Tp4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UsWNU2d3avG0Y8OG1HepkNAUUXro8It1u//t4xlNIr/5BkDu7F8Og+jnoKQh5NAyx
	 UIj260rPYnVUtQqcXjgf3+BgLXyO2GiQFf34I8wY6Irw+rNf7MZVjZjxdHbvs2EoTa
	 0T95F6GC8MjqMGR86CYyYuRSvZtnbrHx2qAHHxjqbjq+DvwNo9c6dnqXDK+OSgYuD8
	 7HmRPTQE+mYAUCRiLte5junWhvDL75hft9N9xs5zx9/ftLpF8nJR0oNbhEevSGaFTz
	 tpV3kolHA75XT4TJG99nv1EsAgPDatG4X7orxzKXki4QZ0z9HBx4np4/oM4cC1I+mT
	 0oVsbbe9HNvyg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 2/7] dma-heap: charge dma-buf memory via explicit
 memcg
To: Albert Esteve <aesteve@redhat.com>
In-Reply-To: <20261124-v2_20230123_tjmercier_google_com-v6-2-dce12fa03ad6@redhat.com>
References: <20261124-v2_20230123_tjmercier_google_com-v6-0-dce12fa03ad6@redhat.com>
 <20261124-v2_20230123_tjmercier_google_com-v6-2-dce12fa03ad6@redhat.com>
Date: Fri, 18 Dec 2026 12:37:51 +0530
Message-Id: <179757767120.126338.6845410529077089945.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10307;
 i=sumit.garg@kernel.org; h=from:subject:message-id;
 bh=FVf2oPIMh01hnMstY8raWHzP5LIsGo5o6weYPoSl5LA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVbp96mDQ1evd0nvj3QVtVOI488mMNTPtx1ufdv3ca2
 7we39ia01HKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATMZZlZLjrkn5Fe9ptH65r
 XYc0GK42xrt+i+dyWJS0XG3hyuyaKU2MDA/39TK84vyg4MUWF3/p7TSlInbpDXfYtq35vb7/dKv
 kNWYA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.00 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[42];
	FREEMAIL_CC(0.00)[kernel.org,cmpxchg.org,suse.com,lwn.net,linuxfoundation.org,linaro.org,amd.com,linux.dev,linux-foundation.org,collabora.com,arm.com,google.com,paul-moore.com,namei.org,hallyn.com,gmail.com,infradead.org,vger.kernel.org,lists.freedesktop.org,lists.linaro.org,kvack.org,lists.trustedfirmware.org,redhat.com];
	DKIM_TRACE(0.00)[kernel.org:+];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[172.234.252.31:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 5686A4388E
X-Spamd-Bar: ------
Message-ID-Hash: 5MYH7EFBZIMR5EPWTNVP7TCGAOTRYEDE
X-Message-ID-Hash: 5MYH7EFBZIMR5EPWTNVP7TCGAOTRYEDE
X-MailFrom: sumit.garg@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Sumit Semwal <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, "T.J. Mercier" <tjmercier@google.com>, Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>, Jens Wiklander <
 jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Philipp Stanner <phasta@kernel.org>, airlied@gmail.com, cgroups@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, op-tee@lists.trustedfirmware.org, echanude@redhat.com, mripard@kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/5MYH7EFBZIMR5EPWTNVP7TCGAOTRYEDE/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Sumit Garg via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Sumit Garg <sumit.garg@kernel.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On embedded platforms a central process often allocates dma-buf
> memory on behalf of client applications. Without a way to
> attribute the charge to the requesting client's cgroup, the
> cost lands on the allocator, making per-cgroup memory limits
> ineffective for the actual consumers.
> 
> Add charge_fd to struct dma_heap_allocation_data. When set to
> a valid pidfd or cgroupfd, DMA_HEAP_IOCTL_ALLOC resolves the target
> task's or cgroup's memcg and charges the buffer there via
> obj_cgroup_reserve_dmabuf() inside heap's allocate() callback.
> In the system heap, the object cgroup is passed through
> dma_buf_export_info so that dma_buf_export() stores it and updates
> the MEMCG_DMABUF stat. Without charge_fd, and with the mem_accounting
> module parameter enabled, the buffer is charged to the allocator's own
> cgroup. The __GFP_ACCOUNT flag is removed from system heap allocations
> to avoid double counting. CMA and TEE heaps accept the objcg in the
> callback but ignore it.
> 
> Resolving a charge target outside the caller's own memcg subtree
> requires CAP_SYS_RESOURCE. Without it, any process could charge the
> root cgroup to escape its own limits, or push reclaim and OOM onto
> unrelated cgroups. Charging within the caller's subtree cannot escape
> limits, since descendant usage counts toward the ancestor, and needs
> no privilege.
> 
> Usage examples:
> 
>   1. Central allocator charging to a client at allocation time.
>      The allocator knows the client's PID (e.g., from binder's
>      sender_pid) and uses pidfd to attribute the charge:
> 
>        pid_t client_pid = txn->sender_pid;
>        int pidfd = pidfd_open(client_pid, 0);
> 
>        struct dma_heap_allocation_data alloc = {
>            .len         = buffer_size,
>            .fd_flags    = O_RDWR | O_CLOEXEC,
>            .charge_fd   = pidfd,
>        };
>        ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &alloc);
>        close(pidfd);
>        /* alloc.fd is now charged to client's cgroup */
> 
>   2. Default allocation (no pidfd, mem_accounting=1).
>      When charge_fd is not set and the mem_accounting module
>      parameter is enabled, the buffer is charged to the allocator's
>      own cgroup:
> 
>        struct dma_heap_allocation_data alloc = {
>            .len      = buffer_size,
>            .fd_flags = O_RDWR | O_CLOEXEC,
>        };
>        ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &alloc);
>        /* charged to current process's cgroup */
> 
> Current limitations:
> 
>  - Single-owner model: a dma-buf carries one memcg charge regardless of
>    how many processes share it. Means only the first owner (and exporter)
>    of the shared buffer bears the charge.
>  - Only memcg accounting supported. While this makes sense for system
>    heap buffers, other heaps (e.g., CMA heaps) will require selectively
>    charging also for the dmem controller.
> 
> Signed-off-by: Albert Esteve <aesteve@redhat.com>
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
> index f1f6808c5600..c6bf2e435d74 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1667,8 +1667,10 @@ The following nested keys are defined.
>  		structures.
>  
>  	  dmabuf (npn)
> -		Amount of memory used for exported DMA buffers allocated by the cgroup.
> -		Stays with the allocating cgroup regardless of how the buffer is shared.
> +		Amount of memory used for exported DMA buffers allocated by or on
> +		behalf of the cgroup, this currently includes system heap
> +		allocations. Stays with the cgroup regardless of how the buffer
> +		is shared.
>  
>  	  workingset_refault_anon
>  		Number of refaults of previously evicted anonymous pages.
> diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
> index 945438b88fab..3184e31d9e4c 100644
> --- a/drivers/dma-buf/dma-buf.c
> +++ b/drivers/dma-buf/dma-buf.c
> @@ -750,6 +750,7 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
>  	dmabuf->size = exp_info->size;
>  	dmabuf->exp_name = exp_info->exp_name;
>  	dmabuf->owner = exp_info->owner;
> +	dmabuf->objcg = exp_info->objcg;
>  	spin_lock_init(&dmabuf->name_lock);
>  	init_waitqueue_head(&dmabuf->poll);
>  	dmabuf->cb_in.poll = dmabuf->cb_out.poll = &dmabuf->poll;
> @@ -771,6 +772,8 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
>  
>  	DMA_BUF_TRACE(trace_dma_buf_export, dmabuf);
>  
> +	mem_cgroup_commit_dmabuf(dmabuf);
> +
>  	return dmabuf;
>  
>  err_file:
> diff --git a/drivers/dma-buf/dma-heap.c b/drivers/dma-buf/dma-heap.c
> index 8a6c2b6e0cc6..2f53bc95a45a 100644
> --- a/drivers/dma-buf/dma-heap.c
> +++ b/drivers/dma-buf/dma-heap.c
> @@ -10,6 +10,7 @@
>  #include <linux/device.h>
>  #include <linux/dma-buf.h>
>  #include <linux/dma-heap.h>
> +#include <linux/memcontrol.h>
>  #include <linux/err.h>
>  #include <linux/export.h>
>  #include <linux/list.h>
> @@ -78,6 +79,7 @@ static struct dma_buf *dma_heap_ioctl_allocate(struct file *file, void *data)
>  	struct dma_heap_allocation_data *heap_allocation = data;
>  	struct dma_heap *heap = file->private_data;
>  	struct dma_buf *dmabuf;
> +	struct obj_cgroup *objcg = NULL;
>  	int fd;
>  	size_t len;
>  
> @@ -90,15 +92,34 @@ static struct dma_buf *dma_heap_ioctl_allocate(struct file *file, void *data)
>  	if (heap_allocation->heap_flags & ~DMA_HEAP_VALID_HEAP_FLAGS)
>  		return ERR_PTR(-EINVAL);
>  
> +	if (heap_allocation->__padding != 0)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (heap_allocation->charge_fd) {
> +		objcg = get_obj_cgroup_from_fd(heap_allocation->charge_fd);
> +		if (IS_ERR(objcg))
> +			return ERR_CAST(objcg);
> +	}
> +
> +	if (!objcg && mem_accounting && !mem_cgroup_disabled())
> +		objcg = get_obj_cgroup_from_current();
> +
>  	len = PAGE_ALIGN(heap_allocation->len);
> -	if (!len)
> +	if (!len) {
> +		obj_cgroup_put(objcg);
>  		return ERR_PTR(-EINVAL);
> +	}
>  
>  	dmabuf = heap->ops->allocate(heap, len, heap_allocation->fd_flags,
> -				     heap_allocation->heap_flags);
> +				     heap_allocation->heap_flags, objcg);
>  
> -	if (IS_ERR(dmabuf))
> +	if (IS_ERR(dmabuf)) {
> +		obj_cgroup_put(objcg);
>  		return dmabuf;
> +	}
> +
> +	if (!dmabuf->objcg)
> +		obj_cgroup_put(objcg);
>  
>  	fd = get_unused_fd_flags(heap_allocation->fd_flags);
>  	if (fd < 0) {
> diff --git a/drivers/dma-buf/heaps/cma_heap.c b/drivers/dma-buf/heaps/cma_heap.c
> index 3fb4b946c91a..6c08dc25b177 100644
> --- a/drivers/dma-buf/heaps/cma_heap.c
> +++ b/drivers/dma-buf/heaps/cma_heap.c
> @@ -281,7 +281,8 @@ static const struct dma_buf_ops cma_heap_buf_ops = {
>  static struct dma_buf *cma_heap_allocate(struct dma_heap *heap,
>  					 unsigned long len,
>  					 u32 fd_flags,
> -					 u64 heap_flags)
> +					 u64 heap_flags,
> +					 struct obj_cgroup *objcg)
>  {
>  	struct cma_heap *cma_heap = dma_heap_get_drvdata(heap);
>  	struct cma_heap_buffer *buffer;
> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
> index c8959eadc71d..ad94bb5be736 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c
> @@ -17,6 +17,7 @@
>  #include <linux/err.h>
>  #include <linux/highmem.h>
>  #include <linux/mem_encrypt.h>
> +#include <linux/memcontrol.h>
>  #include <linux/mm.h>
>  #include <linux/set_memory.h>
>  #include <linux/module.h>
> @@ -388,8 +389,6 @@ static struct page *alloc_largest_available(unsigned long size,
>  		if (max_order < orders[i])
>  			continue;
>  		flags = order_flags[i];
> -		if (mem_accounting)
> -			flags |= __GFP_ACCOUNT;
>  		page = alloc_pages(flags, orders[i]);
>  		if (!page)
>  			continue;
> @@ -401,11 +400,13 @@ static struct page *alloc_largest_available(unsigned long size,
>  static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  					    unsigned long len,
>  					    u32 fd_flags,
> -					    u64 heap_flags)
> +					    u64 heap_flags,
> +					    struct obj_cgroup *objcg)
>  {
>  	struct system_heap_buffer *buffer;
>  	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
>  	unsigned long size_remaining = len;
> +	unsigned long nr_pages = PAGE_ALIGN(len) >> PAGE_SHIFT;
>  	unsigned int max_order = orders[0];
>  	struct system_heap_priv *priv = dma_heap_get_drvdata(heap);
>  	bool cc_shared = priv->cc_shared;
> @@ -416,10 +417,15 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	struct page *page, *tmp_page;
>  	int i, ret = -ENOMEM;
>  
> -	buffer = kzalloc_obj(*buffer);
> -	if (!buffer)
> +	if (!obj_cgroup_reserve_dmabuf(objcg, GFP_KERNEL, nr_pages))
>  		return ERR_PTR(-ENOMEM);
>  
> +	buffer = kzalloc_obj(*buffer);
> +	if (!buffer) {
> +		ret = -ENOMEM;
> +		goto cancel_charge;
> +	}
> +
>  	INIT_LIST_HEAD(&buffer->attachments);
>  	mutex_init(&buffer->lock);
>  	buffer->heap = heap;
> @@ -473,6 +479,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	exp_info.size = buffer->len;
>  	exp_info.flags = fd_flags;
>  	exp_info.priv = buffer;
> +	exp_info.objcg = objcg;
>  	dmabuf = dma_buf_export(&exp_info);
>  	if (IS_ERR(dmabuf)) {
>  		ret = PTR_ERR(dmabuf);
> @@ -498,6 +505,8 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>  	list_for_each_entry_safe(page, tmp_page, &pages, lru)
>  		__free_pages(page, compound_order(page));
>  	kfree(buffer);
> +cancel_charge:
> +	obj_cgroup_cancel_dmabuf(objcg, nr_pages);
>  
>  	return ERR_PTR(ret);
>  }
> diff --git a/drivers/tee/tee_heap.c b/drivers/tee/tee_heap.c
> index 007c00156520..83fd14a0aaec 100644
> --- a/drivers/tee/tee_heap.c
> +++ b/drivers/tee/tee_heap.c
> @@ -167,7 +167,8 @@ static const struct dma_buf_ops tee_heap_buf_ops = {
>  
>  static struct dma_buf *tee_dma_heap_alloc(struct dma_heap *heap,
>  					  unsigned long len, u32 fd_flags,
> -					  u64 heap_flags)
> +					  u64 heap_flags,
> +					  struct obj_cgroup *objcg)

FWIW, for the TEE heap change:

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com> # For TEE bits

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
