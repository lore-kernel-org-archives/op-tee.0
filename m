Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C97B606A332
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 20:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=ig9+TPct;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YUUur+mE
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id DD0554DA3B
	for <op-tee@archiver.kernel.org>; Fri,  4 Dec 2026 20:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796416948;
	bh=zSeC/oC6SMG011r73sKYdh/bhJ8T9ObFuIVzL1WMYYg=;
	h=Date:To:Subject:References:In-Reply-To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=ig9+TPctdKlir/Qr1NKCRch3widHXACzylJppIrnjFrQK7sAWMrXE5r1rbZ9j8Biu
	 pwLimfTQfz10FTw5OjaW1QfNQ+MqE8Bo7w9u/erE3MrQ2zp/NXJGWw7tnbhtViMFk9
	 ACebVkSBEccbrRAGsuodBpY6tZMH6LrxtLLva0pPvVF0jkhmV4WtQ15716ys+PtPPE
	 0Op41rtjgw6KQG6ZN8I1DkK/I5PyqxoGkRYRNQXjJTXIFvewx1cdZLuk2rAOF6m160
	 +YMwPqUZvjq1tgRF3S8DHJSUhCHATycIwtCa6cUT3i72/DO4SIfTWTLGBOuZnzQ5NJ
	 WdRzq3SYYdAfg==
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 7F833454CE
	for <op-tee@lists.trustedfirmware.org>; Fri,  4 Dec 2026 20:42:23 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YUUur+mE;
	dkim-atps=neutral
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb606491faso7123615e9.3
        for <op-tee@lists.trustedfirmware.org>; Fri, 04 Dec 2026 12:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796416942; x=1797021742; darn=lists.trustedfirmware.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=YUUur+mEfOfSUo7GSd5saSaqTMYkNaMp9lhflZDjm/yewo9pmXkOo7FqXGzmOBxQAB
         BkuI8FNUFlnzx74K0GePje2cxMewRon9/GWZGH1jdM8lpCJVTBsxAKH/SJWoeEx+DOdP
         s8TUnWxzS4lNXIk15lxFH2EihRsGWRwOEicwHkIYGOycmiNDRaUopUNB2jYXKkB6cDIg
         FnzhAMgyqzJVaL8rU0hg+0HhLH4DT3GcfOcmJc19zlhIYSo6s0YpuWS2sbUUr9qYyFw9
         3c9M2ktY+bad/n6DZalNSlI5YeW2rGBiAvyCGwTl4w0d8rzVYMG4x/zHBZ7bi7u8FQrr
         0Oug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416942; x=1797021742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=O+x3UbJc+tqrc4uOE33MRGOY9Pt7PiBpml6imyXziKJkTA9R1ZI0vUOcUBygTjmxn/
         fXak44hFhRD7wEM8VC9zZVg1M0hrveYGC0ljUei5aAsOBKUlHHg6UnHCEFpDiqETs15z
         fg7F0bXlFTa56EM/RTEsEfze8ULKWuqGRuJKwtREg2RgdrbZIQhxHYetZPoNvnNAit4U
         GRRTqeUIUwILGrECWz8GYvgqZKBfetmNpx1TRtckDfjhwsTkXUHkFIFS/pDKPGUh16vD
         tjlzMdbQ/xePh+qL58nSLDAqn5DaPioQaftp/K61ETl4AXHRUTFUKzzzMT3gVADvJf3o
         4GlA==
X-Forwarded-Encrypted: i=1; AL+hErEs1XbKD1cBpbm307XOKi5IvXCiEJQZ9dBkeFS3dd3LrWqXBAAvtFijfMmE0KFp66XH/dJjgPM=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z+244EoB+Zm/OeHE6LbWcImC+xgfLcKJJwajFbhtojDLxqQJ9Wk
	DO20vGafn4sGjzkJog0uQmZf0OJJo58WZaO5rnzn6+Qzrg/I5HPjg80scnoWCBG7lw==
X-Gm-Gg: AZFdTZeE8HvD/cix20ttXqFZa1tqGHIX4obm3kHOZzHBGHKzL7AeCVmBLo2ShnJzULU
	vHghKk6kDMmqvcAW0NpRLhDxxF6+zrX7lAtOMk3qEQlFuUAnTeMGTExzqSAVwSJm7S4ULgGcz8T
	GBFzQKolqsOSsVkvwWVnHVRgZPal4oNtQDeJQ1EA2JKEUCMUh+kNadUr0IENYgvrIODziZeaQaB
	Ksi7Ovns0hFuL9QhzEjKU8gI6CyKp0KvPx+2BYwxYvM0nH49YQcrzHzd2LI7+oM/O68Z1KkcrNa
	/UoQKBQq9mU/rwLlByT22oiP7+A06HuBqhz9UvVvdYIsu2i+4srAf93XJ6BXVDP5gr+hk8BQj+W
	YknIw0mtIY37JTpmhvPBgc2iazxjdbmaeaGawoqUzVWbKxEmxIG8MpgR0c1+VGj0yI26LrI5eCY
	hna33RlsSd7BfTh0Z3J9e8vD1z2BJkhFJdJIImXKyf0e165vj/PetM83N79R/YemfcgdNr++7JX
	b5E09nCEye7ks55HLZ0xD8NpmFA7Wi7T6R1MD32uYxIZzyMdDZyN7aoFBKIOnTPyMOIC3ykRXjO
	TMAcecST0Y0D+fHUXpoXY1WkA/NsusT3IptR1Yh5BgOZzLcC3n/1Gzcq4I7xu3b+KSI+A4DM1Hq
	aTbgmpDTw5gsgWXn/0sDf7Wb6QdnrU+7855AP8W87Xw==
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr40644145e9.19.1796416941734;
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm7545224f8f.10.2026.12.04.12.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Date: Fri, 4 Dec 2026 20:42:17 +0000
To: Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <axMlqcGkay7HC2vf@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-2.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_TRACE(0.00)[google.com:+];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[27];
	MIME_TRACE(0.00)[0:+];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.52:from];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[209.85.128.52:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	NEURAL_HAM(-0.00)[-1.000];
	ALIAS_RESOLVED(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	MID_RHS_MATCH_FROM(0.00)[];
	DWL_DNSWL_NONE(0.00)[google.com:dkim]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 7F833454CE
X-Spamd-Bar: --
Message-ID-Hash: IGG2FD2EKO343WXQC6SH5VBJHKZB7QB4
X-Message-ID-Hash: IGG2FD2EKO343WXQC6SH5VBJHKZB7QB4
X-MailFrom: vdonnefort@google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Suzuki K Poulose <suzuki.poulose@arm.com>, mark.rutland@arm.com, hch@lst.de, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/IGG2FD2EKO343WXQC6SH5VBJHKZB7QB4/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FSL_HELO_FAKE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:47:52PM +0000, Robin Murphy wrote:
> On 11/11/2026 11:07 am, Vincent Donnefort wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> > 
> > Ideally, lent memory would be "no-map" but that would mean giving up
> > MiBs of useful memory, so let's try to do better with the help of a CMA
> > pool.
> > 
> > On arm64, modifying the direct map at runtime is generally restricted
> > because the linear map defaults to block mapping and splitting blocks at
> > runtime may trigger fatal page fault, unless the CPU implements BBML3
> > or the entire direct map was mapped at page granularity from boot.
> > Forcing last-level mappings system-wide incurs a severe penalty we want
> > to avoid. Instead, this series introduces targeted last-level mappings
> > for designated memory regions, along with a generic "lendable-dma-pool"
> > CMA driver to manage unmapping and remapping on lend/reclaim transitions:
> 
> This has a lot of conceptual overlap with the ongoing CoCo work here:
> 
> https://lore.kernel.org/r/20261202095446.2029567-1-aneesh.kumar@kernel.org
> 
> Delegating memory to a Secure TEE should be the exact same thing as
> delegating memory to a CCA guest in terms of kernel housekeeping - a page
> goes into a different PAS and we can (and must) no longer touch it, that's
> that. Shared memory is actually in the same boat too, it's just "delegated"
> from a guest back to the host, and while the guest does still touch the
> memory in this case, it's still a change of PAS (from Realm back to NS) with
> a potentially similar degree of linear map manipulation.

The way the isolation is enforced changes what the kernel has to do. On a CCA
host, delegation is internal to KVM and doesn't unmap the linear map at all. So
there's no abstraction to reuse.

That series from Aneesh is strictly guest side, and is about sharing memory
(contrary to lending the memory). And just like CCA on the host, it does leave
the memory mapped into the linear map. I do not see any abstraction that
could be reused either.

However, the MEMBLOCK_PTEMAP introduced in this series could benefit CCA guests
by having a fixed-size pool known to contain last-level mappings while keeping
the rest of the linear map with block mappings.

> 
> I appreciate that there are still differences, like some TEEs only being
> prepared to share specific fixed ranges of memory, that justify some new DT
> bindings and/or other specific discovery mechanisms, but beyond that can we
> please try to converge on a single common abstraction of memory state,
> rather than have multiple different implementations of the same thing? Not
> to mention the potential for conflicts - what happens if a CCA guest wants
> to interact directly with a TEE and tries to delegate a Realm IPA through
> this standalone dma-pool mechanism?

the lendable-dma-pool doesn't delegate, it only lets the caller zap and restore
the stage-1 direct map. The caller transport driver owns the actual delegation
protocal.

The guest would need to unmap that memory from its linear map.

Do CCA guests support FF-A anyway? If it does, it would simply have to call the
dma_zap_direct_map() before lending the memory (doesn't even need a pool, since
can_set_direct_map() is already true for those guests).

-- 
Vincent

> 
> To me this still looks suspiciously like all the previous vendor-specific
> "secure heap" proposals in a trenchcoat...
> 
> Thanks,
> Robin.
> 
> > 
> > 1. memblock:
> >     - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.
> > 
> > 2. dma-mapping:
> >     - Introduce the "lendable-dma-pool" CMA reserved-memory driver, along with
> >       generic dma_zap_direct_map() and dma_restore_direct_map() APIs to unmap
> >       pages from the direct map and restore them.
> > 
> > 3. arm64 direct map support:
> >     - Implement the "lendable-dma-pool" hooks.
> > 
> > 4. OP-TEE support:
> >     - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
> >       dma_zap_direct_map() and dma_restore_direct_map().
> > 
> > Testing:
> > ========
> > 
> > Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
> > under both SMC and FF-A transports [2]
> > 
> > static void dump_direct_map(const char *label)
> > {
> > 	printf("\n=== %s ===\n", label);
> > 	fflush(stdout);
> > 	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
> > 	fflush(stdout);
> > }
> > 
> > int main(int argc, char *argv[])
> > {
> > 	int heap_fd;
> > 	int dmabuf_fd;
> > 	struct dma_heap_allocation_data data = { 0 };
> > 	size_t size = 1024 * 1024; /* 1MB */
> > 
> > 	if (argc > 1)
> > 		size = strtoul(argv[1], NULL, 0);
> > 
> > 	dump_direct_map("BEFORE ALLOCATION");
> > 
> > 	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
> > 	if (heap_fd < 0) {
> > 		perror("open /dev/dma_heap/protected,secure-video");
> > 		return 1;
> > 	}
> > 
> > 	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
> > 	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);
> > 
> > 	data.len = size;
> > 	data.fd_flags = O_RDWR | O_CLOEXEC;
> > 	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
> > 		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
> > 		close(heap_fd);
> > 		return 1;
> > 	}
> > 
> > 	dmabuf_fd = data.fd;
> > 	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);
> > 
> > 	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");
> > 
> > 	printf("\nReleasing dmabuf_fd...\n");
> > 	close(dmabuf_fd);
> > 	close(heap_fd);
> > 
> > 	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");
> > 
> > 	return 0;
> > }
> > 
> > [1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
> > [2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8
> > 
> > Changelog:
> > 
> > v3:
> >    - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
> >      "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
> >    - move conflict check to flag-setting time in memblock_setclr_flag()
> >      (Mike)
> >    - Rebase onto v7.4-rc1.
> > 
> > v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
> >    - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
> >    - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
> >    - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
> >    - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
> >    - dt-bindings: Document arm,ffa-lend-pool (Rob)
> >    - Rework the Optee support with a separate ffa_lend_pool.c file.
> >    - use walk_kernel_page_table_range_lockless() for
> >      can_set_direct_map_range() to fix folded page table (Sashiko)
> >    - Add missing TLB flush in ffa_prepare_lend()
> >    - Disable hibernation
> >    - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)
> > 
> > v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)
> > 
> > Vincent Donnefort (8):
> >    memblock: Introduce MEMBLOCK_PTEMAP
> >    arm64: Add support for MEMBLOCK_PTEMAP
> >    dma-contiguous: Expose rmem_cma_ops
> >    dt-bindings: reserved-memory: Add lendable-dma-pool
> >    dma-mapping: Introduce lendable-dma-pool
> >    arm64: Introduce direct_map_is_ptemap()
> >    arm64: Add support for lendable-dma-pool
> >    optee: Add support for lendable-dma-pool
> > 
> >   .../reserved-memory/lendable-dma-pool.yaml    |  58 +++++
> >   arch/arm64/Kconfig                            |   1 +
> >   arch/arm64/include/asm/set_memory.h           |   6 +
> >   arch/arm64/mm/dma-mapping.c                   |  71 +++++
> >   arch/arm64/mm/mmu.c                           |  22 +-
> >   arch/arm64/mm/pageattr.c                      | 121 ++++++++-
> >   drivers/tee/optee/protmem.c                   |  48 +++-
> >   include/linux/dma-map-ops.h                   |   9 +
> >   include/linux/dma-mapping.h                   |  16 ++
> >   include/linux/memblock.h                      |   9 +
> >   kernel/dma/Kconfig                            |   3 +
> >   kernel/dma/Makefile                           |   1 +
> >   kernel/dma/contiguous.c                       |   4 +-
> >   kernel/dma/contiguous.h                       |  10 +
> >   kernel/dma/lendable.c                         | 243 ++++++++++++++++++
> >   mm/memblock.c                                 |  39 ++-
> >   16 files changed, 630 insertions(+), 31 deletions(-)
> >   create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
> >   create mode 100644 kernel/dma/contiguous.h
> >   create mode 100644 kernel/dma/lendable.c
> > 
> > 
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 
