Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08160606A680
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=P+8D1vXJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7/rytF
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 6772450372
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1797011988;
	bh=C0qGgXGyMRRck2Wx8qYJqYvNlYa+hOxqZO89o4f2s38=;
	h=Subject:To:In-Reply-To:References:Date:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=P+8D1vXJLxlmSTyK4qHdho0XqFXVYtmJLeqFygplFAWdJ+6sEs93CLxXp7ndMDZjo
	 hMaQjy4DaNqmlTh9Vj1je648JTouQ1I2Vv+XSrY85Hn2JRuueoJlltL0tqakudELjz
	 bgSu3esNi6s+0YIdSQ5Rb1ibSOIYqGEQm05aJae8AIijaw8hSlwk8LWMyzU/+e3i04
	 1h7iSS1IJUyMT9X0FTs9B6xENM5l4ayXEZaaDdU4dh0GxH4z00c/EZhJaiC94voBxD
	 +vGaTrezdzPcf1E6WJgE5FdFcRgUDXEh9N0uIKkANP+H+NVGp/+fIhf6pe/3x6j6of
	 7NkgHhRfX1ssA==
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id AE654452B4
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR7/rytF;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3427942D5F;
	Fri, 11 Dec 2026 17:58:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA3D1F01562;
	Fri, 11 Dec 2026 17:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011928;
	bh=Ts4Bn0GzBvQIJGVR+YFooJmizxBL3gIRGVKUVD86ig4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aR7/rytFv6jEzM449Mypf2USCcL4pQP2FEB4qgLgDFW0ZgnbNdITmCobW1x6nm3vM
	 R9U96TUWgGbSwXbT1HEJjc0XpBVv78ZMANIrQOThKbxKAd8daFztHC+30Z+r8mojAU
	 YU2WhHbiD0+3pBKNbzWCYz7aWtLqNyQ2tzyfiho2ySCpu63LJt/M/x9WsniXjykZES
	 WdvJ5xlhmNhMU7XTlUpFydOR4nMpp6hhyCqEQBir2yp8T1vEMzFaRDjtGKHr9eL6cb
	 F7lFtth6MtwrGAXACa4lhrk37C5SV4ZEOdFg366iZnr3qFkPKZdON57ERNHawCTri9
	 v7ChECUjU3B5w==
Message-ID: <sashiko-outbox-264197@kernel.org>
Subject: Re: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and
 restore_direct_map()
To: "Vincent Donnefort" <vdonnefort@google.com>, catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210175209.224169-9-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-9-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:58:46 +0000
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.50 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[kernel.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_SPF_ALLOW(-0.20)[+ip4:172.234.252.31:c];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[22];
	REPLYTO_DOM_NEQ_FROM_DOM(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	REPLYTO_DN_EQ_FROM_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	REPLYTO_DOM_NEQ_TO_DOM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MISSING_XM_UA(0.00)[];
	DNSWL_BLOCKED(0.00)[172.234.252.31:from,100.103.45.18:received];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TAGGED_RCPT(0.00)[dt];
	FROM_NO_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.234.224.0/19, country:SG];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	HAS_REPLYTO(0.00)[sashiko-reviews@lists.linux.dev]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: AE654452B4
X-Spamd-Bar: ------
Message-ID-Hash: DRPCBCGVVOKJSHDFGWRSTVWCD4F2ZO5L
X-Message-ID-Hash: DRPCBCGVVOKJSHDFGWRSTVWCD4F2ZO5L
X-MailFrom: sashiko-bot@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-mm@kvack.org, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/DRPCBCGVVOKJSHDFGWRSTVWCD4F2ZO5L/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: sashiko-bot--- via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: mm: restore_direct_map() can take non-IRQ-safe
  swapper_pgdir_lock
- [Low] arm64: mm: MTE tag cache maintenance in
  zap_direct_map()/restore_direct_map()
- [Low] arm64: verify stage-1 unmap in zap_direct_map() suffices under
  pKVM stage-2
--

commit ec3aff510daa132b08a898b6a41ac0a8474b162f
Author: Vincent Donnefort <vdonnefort@google.com>

arm64: Introduce zap_direct_map() and restore_direct_map()

This commit adds zap_direct_map() and restore_direct_map() on arm64 to
unmap and remap kernel direct map ranges for memory lent to secure
world, along with cache and TLB maintenance and hibernation protection.

> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index 07d3dd9324599..697e77cbb2bf9 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c

[ ... ]

> +	/* Flush any lazy vmap TLB aliases left from a previous use */
> +	vm_unmap_aliases();
> +
> +	dcache_clean_inval_poc(start, end);

[Severity: Low]
On systems with FEAT_MTE enabled, do dc civac (via dcache_clean_inval_poc())
and dc ivac (via dcache_inval_poc() in restore_direct_map()) also clean and
invalidate cached MTE allocation tags to the Point of Coherency, or do they
only operate on data cache lines?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Because map_mem() maps linear-map memory with
pgprot_tagged(PAGE_KERNEL) when MTE is enabled, if dc civac and dc ivac only
maintain data lines, zap_direct_map() would leave dirty allocation tags in
non-secure caches that could be written back while secure world owns the
memory, and restore_direct_map() would leave stale cached tags on reclaim.

> +
> +	if (in_ptemap)
> +		ret =3D __set_direct_map_invalid_noflush(page, nr);
> +	else
> +		ret =3D set_direct_map_invalid_noflush(page, nr);
> +
> +	if (ret) {
> +		atomic_dec(&direct_map_zapped);
> +		return ret;
> +	}
> +
> +	flush_tlb_kernel_range(start, end);

[Severity: Low]
As reported by Sumit Garg on v3 [1], when an arm64 host runs under
two-stage translation with host stage-2 enabled (such as pKVM), can a CPU
still speculatively access or cache-fill physical addresses whose EL1
stage-1 direct-map PTEs have been invalidated and flushed with vaale1is,
solely because valid cacheable host stage-2 mappings remain?

This rests on an architecture detail that could not be confirmed from the
kernel source.  Under pKVM, __do_ffa_mem_xfer() handles FFA_MEM_LEND via
ffa_host_share_ranges() -> __pkvm_host_share_ffa(), which marks pages
PKVM_PAGE_SHARED_OWNED without unmapping them from host_mmu.pgt.  If the
answer is yes, unmapping only EL1 stage-1 in zap_direct_map() would not
prevent non-secure speculative accesses on pKVM hosts unless host stage-2
also unmaps lent pages.

[ ... ]

> +/**
> + * restore_direct_map() - Restore a zapped page range in the direct map
> + * @page:	First page of the memory region
> + * @nr:		Number of pages
> + *
> + * Restores the default kernel direct mapping and invalidates caches for=
 a range
> + * previously zapped with zap_direct_map().
> + *
> + * Context: Any context.
> + */
> +void restore_direct_map(struct page *page, unsigned int nr)
> +{
> +	unsigned long start, end;
> +
> +	if (WARN_ON_ONCE(!page || !nr))
> +		return;
> +
> +	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
> +		return;
> +
> +	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
> +		return;

[Severity: Medium]
Can restore_direct_map() acquire the non-IRQ-safe swapper_pgdir_lock,
violating its documented "Any context." guarantee?

On systems with 3-level paging (!pgtable_l4_enabled()) or 2-level paging
(__PAGETABLE_PMD_FOLDED) and block mappings outside MEMBLOCK_PTEMAP,
split_kernel_leaf_mapping() leaves full aligned PUD or PMD leaves unsplit.
Restoring such a range calls __set_direct_map_default_noflush() ->
pageattr_pud_entry() -> set_pud() (or pageattr_pmd_entry() -> set_pmd()),
which routes entries in swapper_pg_dir through set_swapper_pgd() and takes
plain spin_lock(&swapper_pgdir_lock):

vmalloc() / zap_direct_map()
  set_swapper_pgd()
    spin_lock(&swapper_pgdir_lock)
    <hardirq>
      restore_direct_map()
        ...
          set_swapper_pgd()
            spin_lock(&swapper_pgdir_lock)  <-- spins forever

In addition to self-deadlocking on interrupt re-entry, spin_lock() sleeps in
atomic context on PREEMPT_RT.  Should restore_direct_map() document a
stricter context requirement?

[1] https://lore.kernel.org/r/179578166371.172025.10770561998032628043.b4-r=
eview@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175209.2241=
69-1-vdonnefort@google.com?part=3D8
